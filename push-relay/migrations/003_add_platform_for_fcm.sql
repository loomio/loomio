ALTER TABLE relay_registrations ADD COLUMN platform TEXT NOT NULL DEFAULT 'ios' CHECK (platform IN ('ios', 'android'));
DROP INDEX index_relay_registrations_on_host_apns_identity;
CREATE UNIQUE INDEX index_relay_registrations_on_host_device_identity
  ON relay_registrations (host_origin, platform, environment, apns_token_digest);
