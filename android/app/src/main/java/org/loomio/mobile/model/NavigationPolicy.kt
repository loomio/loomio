package org.loomio.mobile.model

import java.net.URI

enum class NavigationDecision {
    ALLOW_IN_WEBVIEW,
    OPEN_EXTERNALLY,
    REJECT
}

class NavigationPolicy(
    private val hostOrigin: String,
    private val authenticationOrigins: Set<String> = emptySet(),
    private val allowLocalDebug: Boolean = false
) {
    fun decision(destination: String): NavigationDecision {
        val uri = try {
            URI(destination)
        } catch (_: Exception) {
            return NavigationDecision.REJECT
        }
        val scheme = uri.scheme?.lowercase() ?: return NavigationDecision.REJECT
        val host = uri.host?.lowercase()?.takeIf { it.isNotEmpty() } ?: return NavigationDecision.REJECT
        val port = uri.port.takeIf { it > 0 }

        if (matchesOrigin(destination, hostOrigin) &&
            HostOriginValidator.permitsTransport(scheme, host, port, allowLocalDebug)
        ) {
            return NavigationDecision.ALLOW_IN_WEBVIEW
        }
        if (scheme != "https") return NavigationDecision.REJECT
        if (authenticationOrigins.any { matchesOrigin(destination, it) }) {
            return NavigationDecision.ALLOW_IN_WEBVIEW
        }
        return NavigationDecision.OPEN_EXTERNALLY
    }

    companion object {
        fun matchesOrigin(first: String, second: String): Boolean {
            val a = runCatching { URI(first) }.getOrNull() ?: return false
            val b = runCatching { URI(second) }.getOrNull() ?: return false
            val schemeA = a.scheme?.lowercase() ?: return false
            val schemeB = b.scheme?.lowercase() ?: return false
            val hostA = a.host?.lowercase() ?: return false
            val hostB = b.host?.lowercase() ?: return false
            return schemeA == schemeB && hostA == hostB && effectivePort(a) == effectivePort(b)
        }

        private fun effectivePort(uri: URI): Int? {
            if (uri.port > 0) return uri.port
            return when (uri.scheme?.lowercase()) {
                "https" -> 443
                "http" -> 80
                else -> null
            }
        }
    }
}
