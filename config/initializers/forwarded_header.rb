# Reverse proxies in front of Loomio (nginx, Cloudflare, kamal-proxy) set
# X-Forwarded-For and pass client-supplied RFC 7239 Forwarded headers through
# unchanged. Rack 3.2 prefers Forwarded over X-Forwarded-For by default, which
# would let a client spoof a private IP to bypass Rack::Attack and SpamRules.
Rack::Request.forwarded_priority = [:x_forwarded]
