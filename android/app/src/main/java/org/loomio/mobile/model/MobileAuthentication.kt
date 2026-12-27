package org.loomio.mobile.model

import kotlinx.serialization.SerialName
import kotlinx.serialization.Serializable
import java.net.URI
import java.net.URLDecoder
import java.nio.charset.StandardCharsets

data class ConnectionProposal(
    val configUrl: String
) {
    val origin: String
        get() {
            val uri = URI(configUrl)
            val port = uri.port.takeIf { it > 0 }
            val portPart = when {
                port == null -> ""
                uri.scheme.equals("https", ignoreCase = true) && port == 443 -> ""
                uri.scheme.equals("http", ignoreCase = true) && port == 80 -> ""
                else -> ":$port"
            }
            return "${uri.scheme.lowercase()}://${uri.host.lowercase()}$portPart"
        }
}

sealed class ConnectionLinkException(message: String) : Exception(message) {
    class InvalidLink : ConnectionLinkException("This Loomio connection link is invalid.")
    class InvalidConfigUrl : ConnectionLinkException("The connection link does not contain a valid Loomio configuration URL.")
}

object ConnectionLinkParser {
    const val CONFIG_PATH = "/api/v1/mobile/config"
    private const val MAX_LINK_LENGTH = 2_048

    fun parse(rawUrl: String, allowLocalDebug: Boolean = false): ConnectionProposal {
        if (rawUrl.toByteArray(StandardCharsets.UTF_8).size > MAX_LINK_LENGTH) {
            throw ConnectionLinkException.InvalidLink()
        }
        val uri = runCatching { URI(rawUrl) }.getOrNull() ?: throw ConnectionLinkException.InvalidLink()
        if (!uri.scheme.equals("loomio", ignoreCase = true) ||
            !uri.host.equals("connect", ignoreCase = true) ||
            !uri.rawPath.isNullOrEmpty() ||
            uri.rawFragment != null
        ) {
            throw ConnectionLinkException.InvalidLink()
        }
        val query = uri.rawQuery ?: throw ConnectionLinkException.InvalidLink()
        val parts = query.split("&").filter { it.isNotEmpty() }
        if (parts.size != 1) throw ConnectionLinkException.InvalidLink()
        val pair = parts.first().split("=", limit = 2)
        if (pair.size != 2 || pair[0] != "config") throw ConnectionLinkException.InvalidLink()
        val decoded = URLDecoder.decode(pair[1], StandardCharsets.UTF_8.name())
        if (decoded.toByteArray(StandardCharsets.UTF_8).size > MAX_LINK_LENGTH) {
            throw ConnectionLinkException.InvalidLink()
        }
        validateConfigUrl(decoded, allowLocalDebug)
        return ConnectionProposal(configUrl = decoded)
    }

    fun proposalForHostInput(input: String, allowLocalDebug: Boolean = false): ConnectionProposal {
        val origin = HostOriginValidator.canonicalOrigin(input.trim(), allowLocalDebug = allowLocalDebug)
        return ConnectionProposal(configUrl = "$origin$CONFIG_PATH")
    }

    fun validateConfigUrl(rawUrl: String, allowLocalDebug: Boolean = false) {
        val uri = runCatching { URI(rawUrl) }.getOrNull() ?: throw ConnectionLinkException.InvalidConfigUrl()
        val host = uri.host?.takeIf { it.isNotEmpty() } ?: throw ConnectionLinkException.InvalidConfigUrl()
        val port = uri.port.takeIf { it > 0 }
        if (!HostOriginValidator.permitsTransport(uri.scheme, host, port, allowLocalDebug) ||
            uri.rawUserInfo != null ||
            uri.rawPath != CONFIG_PATH ||
            uri.rawQuery != null ||
            uri.rawFragment != null
        ) {
            throw ConnectionLinkException.InvalidConfigUrl()
        }
    }
}

@Serializable
data class MobileHostConfiguration(
    @SerialName("protocol_version") val protocolVersion: Int,
    val issuer: String,
    @SerialName("authorization_endpoint") val authorizationEndpoint: String,
    @SerialName("token_endpoint") val tokenEndpoint: String,
    @SerialName("web_session_ticket_endpoint") val webSessionTicketEndpoint: String,
    @SerialName("web_session_bootstrap_endpoint") val webSessionBootstrapEndpoint: String,
    @SerialName("relay_authorization_endpoint") val relayAuthorizationEndpoint: String,
    @SerialName("push_registration_endpoint") val pushRegistrationEndpoint: String,
    @SerialName("activity_endpoint") val activityEndpoint: String,
    @SerialName("device_endpoint") val deviceEndpoint: String
) {
    fun validate(proposal: ConnectionProposal) {
        if (protocolVersion != 1) throw MobileAuthenticationException.UnsupportedProtocol()
        val expectedOrigin = proposal.origin
        val endpoints = listOf(
            issuer,
            authorizationEndpoint,
            tokenEndpoint,
            webSessionTicketEndpoint,
            webSessionBootstrapEndpoint,
            relayAuthorizationEndpoint,
            pushRegistrationEndpoint,
            activityEndpoint,
            deviceEndpoint
        )
        val valid = endpoints.all { endpoint ->
            val uri = runCatching { URI(endpoint) }.getOrNull() ?: return@all false
            NavigationPolicy.matchesOrigin(endpoint, expectedOrigin) &&
                uri.rawUserInfo == null &&
                uri.rawQuery == null &&
                uri.rawFragment == null
        }
        val issuerPath = runCatching { URI(issuer).rawPath.orEmpty() }.getOrDefault("invalid")
        if (!valid || (issuerPath.isNotEmpty() && issuerPath != "/")) {
            throw MobileAuthenticationException.CrossOriginConfiguration()
        }
    }
}

@Serializable
data class ActivityPage(
    val activity: List<ActivityItem>,
    @SerialName("next_before_id") val nextBeforeId: Int? = null
)

@Serializable
data class ActivityItem(
    val id: Int,
    val kind: String,
    val title: String? = null,
    val body: String? = null,
    val name: String? = null,
    @SerialName("actor_name") val actorName: String? = null,
    val url: String,
    @SerialName("created_at") val createdAt: String,
    val viewed: Boolean = false
) {
    val displayTitle: String
        get() = title?.takeIf { it.isNotBlank() }
            ?: name?.takeIf { it.isNotBlank() }
            ?: kind.replace('_', ' ').replaceFirstChar { it.uppercase() }

    val notificationBody: String
        get() {
            body?.takeIf { it.isNotBlank() }?.let { return it }
            val actor = actorName?.takeIf { it.isNotBlank() }
            val subject = title?.takeIf { it.isNotBlank() } ?: name?.takeIf { it.isNotBlank() }
            if (actor != null && subject != null) return "$actor — $subject"
            return displayTitle
        }

    fun destinationUrl(on: ConnectedHost): String? = resolveRelativeDestination(url, on)

    companion object {
        fun resolveRelativeDestination(path: String?, host: ConnectedHost): String? {
            if (path == null || !path.startsWith("/") || path.startsWith("//")) return null
            val resolved = runCatching { URI(host.origin).resolve(path).toString() }.getOrNull() ?: return null
            return resolved.takeIf { NavigationPolicy.matchesOrigin(it, host.origin) }
        }
    }
}

@Serializable
data class MobileTokenResponse(
    @SerialName("token_type") val tokenType: String,
    @SerialName("access_token") val accessToken: String,
    @SerialName("expires_in") val expiresIn: Int,
    @SerialName("refresh_token") val refreshToken: String,
    @SerialName("refresh_token_expires_in") val refreshTokenExpiresIn: Int,
    val device: Device,
    val scope: String
) {
    @Serializable
    data class Device(
        val id: String,
        val name: String
    )
}

@Serializable
data class WebSessionTicketResponse(
    val ticket: String,
    @SerialName("expires_in") val expiresIn: Int
)

data class WebSessionBootstrap(
    val endpoint: String,
    val ticket: String
)

data class AuthenticatedConnection(
    val host: ConnectedHost,
    val token: MobileTokenResponse,
    val bootstrap: WebSessionBootstrap,
    val configuration: MobileHostConfiguration
)

@Serializable
data class RelayAuthorizationResponse(
    val authorization: String,
    @SerialName("expires_in") val expiresIn: Int,
    @SerialName("relay_registration_endpoint") val relayRegistrationEndpoint: String
)

@Serializable
data class RelayRegistrationResponse(
    @SerialName("registration_id") val registrationId: String
)

@Serializable
data class PushRegistrationStatusResponse(
    val registered: Boolean
)

@Serializable
data class StoredDeviceCredential(
    val deviceId: String,
    val refreshToken: String,
    val accessToken: String? = null,
    val accessTokenExpiresAtEpochMs: Long? = null,
    val pushToken: String? = null,
    val pushEnvironment: String? = null,
    val registrationId: String? = null
) {
    fun validAccessToken(
        nowMs: Long = System.currentTimeMillis(),
        leewayMs: Long = 60_000L
    ): String? {
        val token = accessToken?.takeIf { it.isNotEmpty() } ?: return null
        val expiresAt = accessTokenExpiresAtEpochMs ?: return null
        return if (expiresAt - nowMs > leewayMs) token else null
    }

    fun updatingTokens(
        deviceId: String,
        accessToken: String,
        expiresInSeconds: Int,
        refreshToken: String,
        nowMs: Long = System.currentTimeMillis()
    ): StoredDeviceCredential = copy(
        deviceId = deviceId,
        refreshToken = refreshToken,
        accessToken = accessToken,
        accessTokenExpiresAtEpochMs = nowMs + expiresInSeconds.coerceAtLeast(0) * 1_000L
    )

    fun clearingAccessToken(): StoredDeviceCredential = copy(
        accessToken = null,
        accessTokenExpiresAtEpochMs = null
    )
}

sealed class MobileAuthenticationException(message: String) : Exception(message) {
    class UnsupportedHost : MobileAuthenticationException("This Loomio host does not support the mobile app.")
    class InvalidResponse : MobileAuthenticationException("The Loomio host returned an invalid mobile authentication response.")
    class UnsupportedProtocol : MobileAuthenticationException("This Loomio host uses an unsupported mobile protocol version.")
    class CrossOriginConfiguration : MobileAuthenticationException("The Loomio host advertised an unsafe authentication endpoint.")
    class InvalidCallback : MobileAuthenticationException("The authentication callback was invalid.")
    class StateMismatch : MobileAuthenticationException("The authentication response did not match this sign-in attempt.")
    class Cancelled : MobileAuthenticationException("Sign-in was cancelled.")
    class TokenExpired : MobileAuthenticationException("Your session token expired. Please try again.")
    class MissingPushRegistration : MobileAuthenticationException("Push notifications are not registered for this device yet.")
    class ReauthenticationRequired(message: String) : MobileAuthenticationException(message)
    class Server(message: String) : MobileAuthenticationException(message)
}
