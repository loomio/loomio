package org.loomio.mobile

import kotlinx.coroutines.test.runTest
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import org.loomio.mobile.model.ActivityItem
import org.loomio.mobile.model.ActivityPage
import org.loomio.mobile.model.AuthenticatedConnection
import org.loomio.mobile.model.ConnectedHost
import org.loomio.mobile.model.ConnectionProposal
import org.loomio.mobile.model.MobileAuthenticationException
import org.loomio.mobile.model.MobileHostConfiguration
import org.loomio.mobile.model.MobileTokenResponse
import org.loomio.mobile.model.StoredDeviceCredential
import org.loomio.mobile.model.WebSessionBootstrap
import org.loomio.mobile.service.ConnectionStore
import org.loomio.mobile.service.CredentialStore
import org.loomio.mobile.service.HostListStorage
import org.loomio.mobile.service.MobileAuthenticationProviding
import org.loomio.mobile.service.NotificationContentResolver
import java.util.UUID

class ConnectionAndNotificationTests {
    @Test
    fun singleServerHidesTopBarAndMultiServerShowsTopBarAndResolvesNotifications() = runTest {
        val storage = InMemoryHostStorage()
        val creds = InMemoryCredentialStore()
        val auth = FakeMobileAuthService()
        val store = ConnectionStore(storage, auth, creds)

        store.proposeConnection("https://www.loomio.com")
        store.confirmConnection {}
        assertEquals(1, store.uiState.value.connections.size)
        assertFalse(store.uiState.value.showsTopBar)

        store.proposeConnection("https://loomio.nz")
        store.confirmConnection {}
        assertEquals(2, store.uiState.value.connections.size)
        assertTrue(store.uiState.value.showsTopBar)

        store.registerPushIfPossible("fcm-token-123456789012345678901234567890", "production")
        val nzConn = store.uiState.value.connections.first { it.host.origin == "https://loomio.nz" }
        assertTrue(nzConn.pushRegistered)

        auth.activityByOrigin["https://loomio.nz"] = listOf(
            ActivityItem(
                id = 77,
                kind = "new_comment",
                title = "Q3 Budget",
                body = "Rob commented on Q3 Budget",
                actorName = "Rob",
                url = "/d/q3-budget/77",
                createdAt = "2026-12-03T00:00:00Z",
                viewed = false
            )
        )

        val resolver = NotificationContentResolver(store, auth)
        val resolved = resolver.resolve(nzConn.registrationId, "notification")
        assertEquals("Q3 Budget", resolved?.title)
        assertEquals("loomio.nz", resolved?.subtitle)
        assertEquals("Rob commented on Q3 Budget", resolved?.body)
        assertEquals("/d/q3-budget/77", resolved?.destinationPath)

        // Deep-link valid relative path; reject cross-origin path.
        store.openNotification(nzConn.registrationId, "/d/q3-budget/77")
        assertEquals("https://loomio.nz/d/q3-budget/77", store.uiState.value.selectedConnection?.webDestination)

        store.openNotification(nzConn.registrationId, "//evil.example/phish")
        assertEquals("https://loomio.nz/notifications", store.uiState.value.selectedConnection?.webDestination)

        // Disconnect one server leaves the other intact and hides top bar again.
        store.disconnect(nzConn.host.id)
        assertEquals(1, store.uiState.value.connections.size)
        assertFalse(store.uiState.value.showsTopBar)
        assertNull(creds.load(nzConn.host.id))
    }

    @Test
    fun cachedAccessTokenReusedAndReconnectRestoresAuthAfterInvalidGrant() = runTest {
        val storage = InMemoryHostStorage()
        val creds = InMemoryCredentialStore()
        val auth = FakeMobileAuthService()
        val store = ConnectionStore(storage, auth, creds)

        store.proposeConnection("https://www.loomio.com")
        store.confirmConnection {}
        val host = store.uiState.value.connections.single().host
        store.consumeWebSessionBootstrap(host.id)

        // Cached access token avoids rotating the refresh token on subsequent calls.
        store.registerPushIfPossible("fcm-token-abc", "production")
        store.loadActivity()
        store.sendTestPush(host.id, fcmToken = "fcm-token-abc", environment = "production")
        assertEquals(0, auth.refreshCount)

        // An expired access token triggers a single refresh and retry.
        auth.expireNextActivity = true
        store.loadActivity()
        assertEquals(1, auth.refreshCount)
        assertFalse(store.uiState.value.connections.single().needsReauthentication)

        // A 401 invalid_grant on refresh marks the host as needing reauthentication.
        creds.save(creds.load(host.id)!!.clearingAccessToken(), host.id)
        auth.reauthRequired = true
        store.sendTestPush(host.id, fcmToken = "fcm-token-abc", environment = "production")
        assertTrue(store.uiState.value.connections.single().needsReauthentication)

        // In-place reconnect clears reauth state, restores bootstrap, and re-registers push.
        auth.reauthRequired = false
        store.reconnect(host.id, launchBrowser = {}, fcmToken = "fcm-token-abc", environment = "production")
        val reconnected = store.uiState.value.connections.single()
        assertFalse(reconnected.needsReauthentication)
        assertTrue(reconnected.pushRegistered)
        assertEquals(host.id, reconnected.host.id)
        assertTrue(reconnected.webSessionBootstrap != null)
    }

    @Test
    fun foregroundHealthCheckSelfHealsMissingPushRegistration() = runTest {
        val storage = InMemoryHostStorage()
        val creds = InMemoryCredentialStore()
        val auth = FakeMobileAuthService()
        val store = ConnectionStore(storage, auth, creds)

        store.proposeConnection("https://www.loomio.com")
        store.confirmConnection {}
        store.registerPushIfPossible("fcm-token-abc", "production")
        assertEquals(1, auth.registerPushCount)

        auth.serverPushRegistered = false
        store.verifyHealthIfNeeded(fcmToken = "fcm-token-abc", environment = "production", force = true)
        assertEquals(2, auth.registerPushCount)
        assertTrue(store.uiState.value.connections.single().pushRegistered)
    }
}

private class InMemoryHostStorage : HostListStorage {
    private var raw: String? = null
    override fun loadRaw(): String? = raw
    override fun saveRaw(json: String) {
        raw = json
    }
}

private class InMemoryCredentialStore : CredentialStore {
    private val map = mutableMapOf<String, StoredDeviceCredential>()
    override fun load(hostId: String): StoredDeviceCredential? = map[hostId]
    override fun save(credential: StoredDeviceCredential, hostId: String) {
        map[hostId] = credential
    }
    override fun delete(hostId: String) {
        map.remove(hostId)
    }
}

private class FakeMobileAuthService : MobileAuthenticationProviding {
    val activityByOrigin = mutableMapOf<String, List<ActivityItem>>()
    var refreshCount = 0
    var registerPushCount = 0
    var serverPushRegistered = true
    var expireNextActivity = false
    var reauthRequired = false

    override suspend fun connect(
        proposal: ConnectionProposal,
        launchBrowser: (String) -> Unit
    ): AuthenticatedConnection {
        val host = ConnectedHost.fromInput(proposal.origin)
        val config = configuration(host)
        return AuthenticatedConnection(
            host = host,
            token = MobileTokenResponse(
                tokenType = "Bearer",
                accessToken = "access-${host.displayName}",
                expiresIn = 600,
                refreshToken = "refresh-${host.displayName}",
                refreshTokenExpiresIn = 86_400,
                device = MobileTokenResponse.Device(UUID.randomUUID().toString(), "Android"),
                scope = "activity:read"
            ),
            bootstrap = WebSessionBootstrap(config.webSessionBootstrapEndpoint, "lm_ws_test"),
            configuration = config
        )
    }

    override suspend fun configuration(host: ConnectedHost): MobileHostConfiguration {
        val origin = host.origin
        return MobileHostConfiguration(
            protocolVersion = 1,
            issuer = origin,
            authorizationEndpoint = "$origin/mobile/authorize",
            tokenEndpoint = "$origin/api/v1/mobile/token",
            webSessionTicketEndpoint = "$origin/api/v1/mobile/web-session-tickets",
            webSessionBootstrapEndpoint = "$origin/mobile/web-session",
            relayAuthorizationEndpoint = "$origin/api/v1/mobile/relay-authorizations",
            pushRegistrationEndpoint = "$origin/api/v1/mobile/push-registration",
            activityEndpoint = "$origin/api/v1/mobile/activity",
            deviceEndpoint = "$origin/api/v1/mobile/device"
        )
    }

    override suspend fun refresh(host: ConnectedHost, credential: StoredDeviceCredential): MobileTokenResponse {
        if (reauthRequired) {
            throw MobileAuthenticationException.ReauthenticationRequired("The authorization could not be completed.")
        }
        refreshCount += 1
        return MobileTokenResponse(
            tokenType = "Bearer",
            accessToken = "access-${host.displayName}",
            expiresIn = 600,
            refreshToken = "rotated-${host.displayName}",
            refreshTokenExpiresIn = 86_400,
            device = MobileTokenResponse.Device(credential.deviceId, "Android"),
            scope = "activity:read"
        )
    }

    override suspend fun pushRegistrationStatus(
        accessToken: String,
        configuration: MobileHostConfiguration
    ): Boolean = serverPushRegistered

    override suspend fun registerPush(
        fcmToken: String,
        environment: String,
        accessToken: String,
        configuration: MobileHostConfiguration
    ): String {
        registerPushCount += 1
        serverPushRegistered = true
        return UUID.randomUUID().toString()
    }

    override suspend fun sendTestPush(accessToken: String, configuration: MobileHostConfiguration) = Unit

    override suspend fun activity(
        accessToken: String,
        configuration: MobileHostConfiguration,
        beforeId: Int?,
        limit: Int?
    ): ActivityPage {
        if (expireNextActivity) {
            expireNextActivity = false
            throw MobileAuthenticationException.TokenExpired()
        }
        return ActivityPage(activity = activityByOrigin[configuration.issuer].orEmpty())
    }

    override suspend fun markActivityViewed(id: Int, accessToken: String, configuration: MobileHostConfiguration) = Unit
    override suspend fun disconnect(host: ConnectedHost, credential: StoredDeviceCredential) = Unit
}
