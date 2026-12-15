package org.loomio.mobile

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import org.loomio.mobile.model.ConnectedHost
import org.loomio.mobile.model.ConnectionLinkException
import org.loomio.mobile.model.ConnectionLinkParser
import org.loomio.mobile.model.HostOriginException
import org.loomio.mobile.model.HostOriginValidator
import org.loomio.mobile.model.NavigationDecision
import org.loomio.mobile.model.NavigationPolicy
import org.loomio.mobile.model.WebSessionBootstrap
import org.loomio.mobile.service.RenderProcessTerminationAction
import org.loomio.mobile.service.WebNavigationState
import org.loomio.mobile.service.WebRequest

class HostOriginAndNavigationTests {
    @Test
    fun canonicalOriginNormalizesHttpsAndRejectsInsecure() {
        assertEquals("https://www.loomio.com", HostOriginValidator.canonicalOrigin("HTTPS://WWW.LOOMIO.COM:443/"))
        assertEquals("https://loomio.example.org:8443", HostOriginValidator.canonicalOrigin("https://loomio.example.org:8443"))
        assertEquals("http://10.0.2.2:8080", HostOriginValidator.canonicalOrigin("http://10.0.2.2:8080", allowLocalDebug = true))

        try {
            HostOriginValidator.canonicalOrigin("http://example.org", allowLocalDebug = false)
            throw AssertionError("Expected HttpsRequired")
        } catch (_: HostOriginException.HttpsRequired) {
            // expected
        }
    }

    @Test
    fun connectionLinkParserAcceptsValidAndRejectsInvalid() {
        val proposal = ConnectionLinkParser.parse("loomio://connect?config=https%3A%2F%2Floomio.nz%2Fapi%2Fv1%2Fmobile%2Fconfig")
        assertEquals("https://loomio.nz", proposal.origin)

        try {
            ConnectionLinkParser.parse("loomio://connect?config=http%3A%2F%2Floomio.nz%2Fapi%2Fv1%2Fmobile%2Fconfig")
            throw AssertionError("Expected InvalidConfigUrl")
        } catch (_: ConnectionLinkException.InvalidConfigUrl) {
            // expected
        }
    }

    @Test
    fun navigationPolicyDistinguishesOriginExternalAndUnsafe() {
        val policy = NavigationPolicy("https://www.loomio.com")
        assertEquals(NavigationDecision.ALLOW_IN_WEBVIEW, policy.decision("https://www.loomio.com/d/abc"))
        assertEquals(NavigationDecision.OPEN_EXTERNALLY, policy.decision("https://www.loomio.com.evil.test/"))
        assertEquals(NavigationDecision.OPEN_EXTERNALLY, policy.decision("https://example.com"))
        assertEquals(NavigationDecision.REJECT, policy.decision("javascript:alert(1)"))
        assertEquals(NavigationDecision.REJECT, policy.decision("http://www.loomio.com/dashboard"))

        assertEquals(
            NavigationDecision.ALLOW_IN_WEBVIEW,
            policy.subframeDecision("https://challenges.cloudflare.com/cdn-cgi/challenge-platform/h/b")
        )
        assertEquals(NavigationDecision.ALLOW_IN_WEBVIEW, policy.subframeDecision("about:blank"))
        assertEquals(NavigationDecision.ALLOW_IN_WEBVIEW, policy.subframeDecision("about:srcdoc"))
        assertEquals(NavigationDecision.REJECT, policy.subframeDecision("http://challenges.cloudflare.com/"))
        assertEquals(NavigationDecision.REJECT, policy.subframeDecision("javascript:alert(1)"))
        assertEquals(NavigationDecision.REJECT, policy.subframeDecision("file:///etc/passwd"))
    }

    @Test
    fun returningSessionLoadsDashboardAndColdStartDestinationDoesNotDoubleLoad() {
        val host = ConnectedHost.fromInput("https://www.loomio.com")
        val state = WebNavigationState()
        val plan = state.initialPlan(host, bootstrap = null, destination = null)
        assertEquals(WebRequest.Get("https://www.loomio.com/dashboard"), plan.request)
        assertFalse(plan.consumeBootstrap)
        assertFalse(plan.consumeDestination)

        val coldState = WebNavigationState()
        val dest = "https://www.loomio.com/d/thread-1"
        val initial = coldState.initialPlan(host, bootstrap = null, destination = dest)
        assertEquals(WebRequest.Get(dest), initial.request)
        assertTrue(initial.consumeDestination)

        val immediate = coldState.updatePlan(bootstrap = null, destination = dest, currentUrl = null)
        assertNull(immediate.request)
    }

    @Test
    fun bootstrapTakesPriorityOverDestinationAndRenderCrashLoopReports() {
        val host = ConnectedHost.fromInput("https://www.loomio.com")
        val bootstrap = WebSessionBootstrap("https://www.loomio.com/mobile/web-session", "lm_ws_ticket")
        val state = WebNavigationState()

        val initial = state.initialPlan(host, bootstrap = bootstrap, destination = "https://www.loomio.com/notifications")
        assertTrue(initial.request is WebRequest.PostBootstrap)
        assertTrue(state.isBootstrapping)

        val afterFinish = state.didFinishNavigation()
        assertEquals(WebRequest.Get("https://www.loomio.com/notifications"), afterFinish)
        assertFalse(state.isBootstrapping)

        assertEquals(RenderProcessTerminationAction.RELOAD_SILENTLY, state.didTerminateRenderProcess(isInForeground = false, nowMs = 1_000))
        assertEquals(RenderProcessTerminationAction.RELOAD_SILENTLY, state.didTerminateRenderProcess(isInForeground = true, nowMs = 2_000))
        assertEquals(RenderProcessTerminationAction.SHOW_ERROR_AND_REPORT, state.didTerminateRenderProcess(isInForeground = true, nowMs = 10_000))
        assertEquals(RenderProcessTerminationAction.RELOAD_SILENTLY, state.didTerminateRenderProcess(isInForeground = true, nowMs = 50_000))
    }
}
