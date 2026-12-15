'use strict';

const { Address } = require('@haraka/email-address');

// Staff aliases use Haraka's durable outbound queue. Split SMTP transactions
// at RCPT time so a retry cannot forward staff mail twice after Rails fails.
exports.register = function () {
  this.load_forwarding_config();
  this.outbound = this.haraka_require('outbound');
  this.register_hook('rcpt', 'route_recipient', -10);
  this.register_hook('queue', 'queue_forward', -10);
};

function replyHostnames() {
  const raw = [process.env.REPLY_HOSTNAMES, process.env.REPLY_HOSTNAME]
    .filter(Boolean)
    .join(',');
  return [...new Set(raw.split(',').map((h) => h.trim().toLowerCase()).filter(Boolean))];
}

exports.load_forwarding_config = function () {
  const rules = this.config.get('forwarding.json', 'json', () => this.load_forwarding_config());
  if (!rules || Array.isArray(rules) || typeof rules !== 'object') {
    throw new Error('forwarding.json must be an address-to-address object');
  }
  const forwardRules = new Map();
  const hostname = process.env.REPLY_HOSTNAME.toLowerCase();
  const hostnames = new Set(replyHostnames());
  for (const [source, destination] of Object.entries(rules)) {
    const sourceAddresses = source.includes('@')
      ? [source]
      : [...hostnames].map((host) => `${source}@${host}`);
    const destinationAddress = destination === '${SUPPORT_EMAIL}' ? process.env.SUPPORT_EMAIL : destination;
    const to = new Address(destinationAddress);
    for (const sourceAddress of sourceAddresses) {
      const from = new Address(sourceAddress);
      if (from.address.toLowerCase() !== sourceAddress.toLowerCase() || !hostnames.has(from.host.toLowerCase()) ||
          !to.host || hostnames.has(to.host.toLowerCase()) || to.address !== destinationAddress) {
        throw new Error('Forwarding rules must map exact local addresses to external addresses');
      }
      forwardRules.set(from.address.toLowerCase(), to.address);
    }
  }
  let forwardSender;
  if (forwardRules.size) {
    forwardSender = new Address(process.env.LOOMIO_MAIL_FORWARD_SENDER || `postmaster@${hostname}`);
    if (!forwardRules.has(forwardSender.address.toLowerCase())) {
      throw new Error('LOOMIO_MAIL_FORWARD_SENDER must be a monitored forwarding alias');
    }
  }
  this.reply_hostnames = hostnames;
  this.forward_rules = forwardRules;
  this.forward_sender = forwardSender;
  this.preserve_envelope = process.env.LOOMIO_MAIL_FORWARD_PRESERVE_ENVELOPE === 'true';
};

exports.route_recipient = function (next, connection, [recipient]) {
  if (!this.reply_hostnames.has(recipient.host?.toLowerCase())) return next();

  const transaction = connection.transaction;
  const route = this.forward_rules.has(recipient.address.toLowerCase()) ? 'forward' : 'rails';
  if (transaction.notes.loomio_mail_route && transaction.notes.loomio_mail_route !== route) {
    return next(DENYSOFT, 'Separate staff and application recipients; retry this recipient');
  }
  transaction.notes.loomio_mail_route = route;
  if (route === 'forward') return next(OK);
  next();
};

exports.queue_forward = function (next, connection) {
  const transaction = connection.transaction;
  if (transaction.notes.loomio_mail_route !== 'forward') return next();

  const destinations = transaction.rcpt_to.map((recipient) => this.forward_rules.get(recipient.address.toLowerCase()));
  if (destinations.some((destination) => !destination)) {
    return next(DENYSOFT, 'Forwarding destination unavailable');
  }
  transaction.rcpt_to = [...new Set(destinations)].map((destination) => new Address(destination));
  // Keep From, Reply-To, Date, Message-ID and MIME content intact. By default,
  // rewrite the SMTP envelope sender for SPF so failures reach a monitored alias;
  // when delivering to a trusted Inbound Gateway (e.g. Google Workspace), set
  // LOOMIO_MAIL_FORWARD_PRESERVE_ENVELOPE=true so the gateway validates SPF
  // against the original sender and upstream IP.
  // Preserve null senders so failed delivery reports cannot cause bounce loops.
  if (!this.preserve_envelope && transaction.mail_from.address) {
    transaction.mail_from = this.forward_sender;
  }
  this.outbound.send_trans_email(transaction, (status) => {
    if (status === OK) return next(OK, 'Forwarded message queued');
    next(DENYSOFT, 'Unable to queue forwarded message; retry later');
  });
};
