# Loomio Mobile for Android

Native Kotlin + Jetpack Compose companion app for Loomio (`org.loomio.mobile`), mirroring the iOS app's multi-server architecture and zero-knowledge push notifications.

## Features

- Connect to one or more Loomio servers (`loomio.com`, `loomio.eu`, `loomio.nz`, or any HTTPS self-hosted instance).
- PKCE OAuth sign-in via Chrome Custom Tabs (`org.loomio.mobile.android`, callback `org.loomio.mobile:/oauth/callback`) with Android Keystore encrypted credentials (`EncryptedSharedPreferences`).
- Returning sessions open `<host>/dashboard`; single-server users get a full-screen WebView with Mobile settings accessible from `/settings` via the `loomioNative` `WebViewCompat` bridge.
- Zero-knowledge private push notifications: `push.loomio.com` sends a data-only FCM message (`registration_id`, `event_id`, `kind`); `LoomioFirebaseMessagingService` fetches the notification title, localized body, and deep-link directly from the owning Loomio server over HTTPS.
- Errors-only crash reporting to self-hosted Sentry (`loomio-android` on `bugs.loomio.com`) in Release builds, with token/ticket scrubbing.

## Build & Test

```sh
cd android
gradle testDebugUnitTest assembleDebug
```

## Enabling Firebase Cloud Messaging (FCM)

1. Create a Firebase project (free Spark tier) and register Android app `org.loomio.mobile`.
2. Download `google-services.json` and place it at `android/app/google-services.json` (git-ignored).
3. Generate a Firebase service account JSON key for `push.loomio.com` and configure `FCM_SERVICE_ACCOUNT_JSON_FILE` on the relay.
