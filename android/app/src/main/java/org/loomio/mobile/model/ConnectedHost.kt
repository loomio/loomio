package org.loomio.mobile.model

import kotlinx.serialization.Serializable
import java.net.URI
import java.util.UUID

@Serializable
data class ConnectedHost(
    val id: String = UUID.randomUUID().toString(),
    val origin: String
) {
    val displayName: String
        get() = runCatching { URI(origin).host }.getOrNull()?.takeIf { it.isNotEmpty() } ?: origin

    val dashboardUrl: String
        get() = "${origin.trimEnd('/')}/dashboard"

    val notificationsUrl: String
        get() = "${origin.trimEnd('/')}/notifications"

    companion object {
        fun fromInput(
            input: String,
            id: String = UUID.randomUUID().toString(),
            allowLocalDebug: Boolean = false
        ): ConnectedHost {
            val canonical = HostOriginValidator.canonicalOrigin(input.trim(), allowLocalDebug = allowLocalDebug)
            return ConnectedHost(id = id, origin = canonical)
        }
    }
}

sealed class HostOriginException(message: String) : Exception(message) {
    class InvalidUrl : HostOriginException("Enter a valid Loomio host, such as https://example.org.")
    class HttpsRequired : HostOriginException("Loomio hosts must use HTTPS.")
    class CredentialsNotAllowed : HostOriginException("The host address cannot contain a username or password.")
    class OriginOnly : HostOriginException("Enter only the host origin, without a path, query, or fragment.")
}

object HostOriginValidator {
    fun canonicalOrigin(raw: String, allowLocalDebug: Boolean = false): String {
        val uri = try {
            URI(raw)
        } catch (_: Exception) {
            throw HostOriginException.InvalidUrl()
        }
        val scheme = uri.scheme?.lowercase() ?: throw HostOriginException.InvalidUrl()
        val host = uri.host?.lowercase()?.takeIf { it.isNotEmpty() } ?: throw HostOriginException.InvalidUrl()
        val port = uri.port.takeIf { it > 0 }

        if (!permitsTransport(scheme, host, port, allowLocalDebug)) {
            throw HostOriginException.HttpsRequired()
        }
        if (uri.rawUserInfo != null) {
            throw HostOriginException.CredentialsNotAllowed()
        }
        val path = uri.rawPath.orEmpty()
        if ((path.isNotEmpty() && path != "/") || uri.rawQuery != null || uri.rawFragment != null) {
            throw HostOriginException.OriginOnly()
        }
        val normalizedPort = when {
            port == null -> ""
            scheme == "https" && port == 443 -> ""
            scheme == "http" && port == 80 -> ""
            else -> ":$port"
        }
        return "$scheme://$host$normalizedPort"
    }

    fun permitsTransport(
        scheme: String?,
        host: String,
        port: Int?,
        allowLocalDebug: Boolean = false
    ): Boolean {
        val loweredScheme = scheme?.lowercase()
        if (loweredScheme == "https") return true
        if (!allowLocalDebug) return false
        val loweredHost = host.lowercase()
        return loweredScheme == "http" &&
            (loweredHost == "localhost" || loweredHost == "10.0.2.2") &&
            port == 8080
    }
}
