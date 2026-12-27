package org.loomio.mobile.service

import org.loomio.mobile.model.ConnectedHost
import org.loomio.mobile.model.WebSessionBootstrap

sealed class WebRequest {
    data class Get(val url: String) : WebRequest()
    data class PostBootstrap(val endpoint: String, val formBody: ByteArray) : WebRequest() {
        override fun equals(other: Any?): Boolean {
            if (this === other) return true
            if (other !is PostBootstrap) return false
            return endpoint == other.endpoint && formBody.contentEquals(other.formBody)
        }

        override fun hashCode(): Int = 31 * endpoint.hashCode() + formBody.contentHashCode()
    }
}

data class WebNavigationPlan(
    val request: WebRequest?,
    val consumeBootstrap: Boolean,
    val consumeDestination: Boolean
)

enum class RenderProcessTerminationAction {
    RELOAD_SILENTLY,
    SHOW_ERROR_AND_REPORT
}

class WebNavigationState {
    var isBootstrapping: Boolean = false
        private set
    private var activeBootstrap: WebSessionBootstrap? = null
    var pendingDestination: String? = null
        private set
    var activeInitialDestination: String? = null
        private set
    private var lastForegroundTerminationMs: Long? = null
    private var recentForegroundTerminationCount: Int = 0

    fun initialPlan(
        host: ConnectedHost,
        bootstrap: WebSessionBootstrap?,
        destination: String?
    ): WebNavigationPlan {
        if (bootstrap != null) {
            isBootstrapping = true
            activeBootstrap = bootstrap
            pendingDestination = destination
            activeInitialDestination = null
            return WebNavigationPlan(
                request = WebRequest.PostBootstrap(
                    endpoint = bootstrap.endpoint,
                    formBody = "ticket=${java.net.URLEncoder.encode(bootstrap.ticket, "UTF-8")}".toByteArray()
                ),
                consumeBootstrap = true,
                consumeDestination = destination != null
            )
        }
        if (destination != null) {
            activeInitialDestination = destination
            return WebNavigationPlan(
                request = WebRequest.Get(destination),
                consumeBootstrap = false,
                consumeDestination = true
            )
        }
        activeInitialDestination = null
        return WebNavigationPlan(
            request = WebRequest.Get(host.dashboardUrl),
            consumeBootstrap = false,
            consumeDestination = false
        )
    }

    fun updatePlan(
        bootstrap: WebSessionBootstrap?,
        destination: String?,
        currentUrl: String?
    ): WebNavigationPlan {
        if (bootstrap != null) {
            if (activeBootstrap == bootstrap) {
                return WebNavigationPlan(request = null, consumeBootstrap = true, consumeDestination = false)
            }
            isBootstrapping = true
            activeBootstrap = bootstrap
            if (destination != null) pendingDestination = destination
            activeInitialDestination = null
            return WebNavigationPlan(
                request = WebRequest.PostBootstrap(
                    endpoint = bootstrap.endpoint,
                    formBody = "ticket=${java.net.URLEncoder.encode(bootstrap.ticket, "UTF-8")}".toByteArray()
                ),
                consumeBootstrap = true,
                consumeDestination = destination != null
            )
        }
        activeBootstrap = null
        if (destination == null) {
            activeInitialDestination = null
            return WebNavigationPlan(request = null, consumeBootstrap = false, consumeDestination = false)
        }
        if (isBootstrapping) {
            pendingDestination = destination
            return WebNavigationPlan(request = null, consumeBootstrap = false, consumeDestination = true)
        }
        if (activeInitialDestination == destination) {
            return WebNavigationPlan(request = null, consumeBootstrap = false, consumeDestination = true)
        }
        activeInitialDestination = null
        if (currentUrl == destination) {
            return WebNavigationPlan(request = null, consumeBootstrap = false, consumeDestination = true)
        }
        return WebNavigationPlan(
            request = WebRequest.Get(destination),
            consumeBootstrap = false,
            consumeDestination = true
        )
    }

    fun didFinishNavigation(): WebRequest? {
        isBootstrapping = false
        activeInitialDestination = null
        val next = pendingDestination ?: return null
        pendingDestination = null
        return WebRequest.Get(next)
    }

    fun didFailNavigation(cancelled: Boolean) {
        if (cancelled) return
        isBootstrapping = false
        activeInitialDestination = null
    }

    fun didTerminateRenderProcess(
        isInForeground: Boolean,
        nowMs: Long = System.currentTimeMillis()
    ): RenderProcessTerminationAction {
        isBootstrapping = false
        activeInitialDestination = null
        if (!isInForeground) {
            recentForegroundTerminationCount = 0
            lastForegroundTerminationMs = null
            return RenderProcessTerminationAction.RELOAD_SILENTLY
        }
        val last = lastForegroundTerminationMs
        recentForegroundTerminationCount = if (last != null && nowMs - last <= 30_000L) {
            recentForegroundTerminationCount + 1
        } else {
            1
        }
        lastForegroundTerminationMs = nowMs
        return if (recentForegroundTerminationCount >= 2) {
            RenderProcessTerminationAction.SHOW_ERROR_AND_REPORT
        } else {
            RenderProcessTerminationAction.RELOAD_SILENTLY
        }
    }
}
