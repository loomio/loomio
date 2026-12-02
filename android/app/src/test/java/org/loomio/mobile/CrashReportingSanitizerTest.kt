package org.loomio.mobile

import io.sentry.Breadcrumb
import io.sentry.SentryEvent
import io.sentry.protocol.Message
import io.sentry.protocol.Request
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import org.loomio.mobile.service.CrashReportingSanitizer

class CrashReportingSanitizerTest {
    @Test
    fun sanitizedDsnRequiresHttps() {
        assertNull(CrashReportingSanitizer.sanitizedDsn(null))
        assertNull(CrashReportingSanitizer.sanitizedDsn(""))
        assertNull(CrashReportingSanitizer.sanitizedDsn("http://key@bugs.loomio.com/19"))
        assertEquals(
            "https://key@bugs.loomio.com/19",
            CrashReportingSanitizer.sanitizedDsn(" https://key@bugs.loomio.com/19 ")
        )
    }

    @Test
    fun scrubCredentialsRedactsTokensTicketsAndQueryParams() {
        val raw = "ticket=lm_ws_abc123 Authorization: Bearer secret.jwt https://www.loomio.com/oauth/callback?code=abc&state=xyz"
        val scrubbed = CrashReportingSanitizer.scrubCredentials(raw)
        assertFalse(scrubbed.contains("lm_ws_"))
        assertFalse(scrubbed.contains("secret.jwt"))
        assertFalse(scrubbed.contains("code=abc"))
        assertFalse(scrubbed.contains("state=xyz"))
        assertTrue(scrubbed.contains("[redacted]"))
    }

    @Test
    fun sanitizeBreadcrumbAndEventStripSecrets() {
        val crumb = Breadcrumb().apply {
            message = "Token lm_rt_secret_123"
            setData("host", "www.loomio.com")
            setData("refresh_token", "top-secret")
        }
        val cleanedCrumb = CrashReportingSanitizer.sanitize(crumb)
        assertEquals("Token [redacted]", cleanedCrumb.message)
        assertEquals("www.loomio.com", cleanedCrumb.data["host"])
        assertEquals("[redacted]", cleanedCrumb.data["refresh_token"])

        val event = SentryEvent().apply {
            message = Message().apply { formatted = "Failed Bearer xyz" }
            request = Request().apply {
                cookies = "session=abc"
                headers = mapOf("Authorization" to "Bearer xyz", "Accept" to "application/json")
            }
        }
        val cleanedEvent = CrashReportingSanitizer.sanitize(event)
        assertEquals("Failed [redacted]", cleanedEvent.message?.formatted)
        assertNull(cleanedEvent.request?.cookies)
        assertNull(cleanedEvent.request?.headers?.get("Authorization"))
        assertEquals("application/json", cleanedEvent.request?.headers?.get("Accept"))
    }
}
