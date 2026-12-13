package org.loomio.mobile.service

import android.content.Context
import io.sentry.Breadcrumb
import io.sentry.Sentry
import io.sentry.SentryEvent
import io.sentry.SentryLevel
import io.sentry.android.core.SentryAndroid
import io.sentry.protocol.Message
import org.loomio.mobile.BuildConfig
import org.loomio.mobile.model.ConnectedHost
import java.net.URI

object CrashReporting {
    fun start(context: Context, rawDsn: String = BuildConfig.SENTRY_DSN) {
        val dsn = CrashReportingSanitizer.sanitizedDsn(rawDsn) ?: return
        SentryAndroid.init(context) { options ->
            options.dsn = dsn
            options.isSendDefaultPii = true
            options.isAttachScreenshot = false
            options.isAttachViewHierarchy = false
            options.tracesSampleRate = 0.0
            options.isEnableAutoSessionTracking = true
            options.environment = if (BuildConfig.DEBUG) "debug" else "production"
            options.setBeforeSend { event, _ ->
                CrashReportingSanitizer.sanitize(event)
            }
            options.setBeforeBreadcrumb { breadcrumb, _ ->
                CrashReportingSanitizer.sanitize(breadcrumb)
            }
        }
    }

    fun setActiveHost(host: ConnectedHost?) {
        Sentry.configureScope { scope ->
            if (host != null) {
                scope.setTag("loomio_host", host.displayName)
            } else {
                scope.removeTag("loomio_host")
            }
        }
    }

    fun recordBreadcrumb(category: String, message: String, level: SentryLevel = SentryLevel.INFO) {
        val crumb = Breadcrumb().apply {
            this.category = category
            this.message = CrashReportingSanitizer.scrubCredentials(message)
            this.level = level
        }
        Sentry.addBreadcrumb(crumb)
    }

    fun captureNonFatal(message: String, category: String) {
        val event = SentryEvent().apply {
            level = SentryLevel.ERROR
            this.message = Message().apply {
                formatted = CrashReportingSanitizer.scrubCredentials(message)
            }
            setTag("category", category)
        }
        Sentry.captureEvent(event)
    }
}

object CrashReportingSanitizer {
    private val sensitiveKeys = setOf(
        "authorization",
        "cookie",
        "set-cookie",
        "ticket",
        "token",
        "access_token",
        "refresh_token",
        "fcm_token",
        "apns_token",
        "code",
        "code_verifier",
        "password",
        "secret"
    )

    private val loomioTokenRegex = Regex("""\blm_(?:ws|rt|at)_[A-Za-z0-9_-]+\b""")
    private val bearerRegex = Regex("""(?i)\bBearer\s+[A-Za-z0-9._~+/=-]+""")
    private val querySecretRegex = Regex("""(?i)([?&](?:ticket|token|access_token|refresh_token|code|code_verifier|state)=)[^&\s#]+""")

    fun sanitizedDsn(raw: String?): String? {
        val trimmed = raw?.trim().orEmpty()
        if (trimmed.isEmpty()) return null
        val uri = runCatching { URI(trimmed) }.getOrNull() ?: return null
        if (!uri.scheme.equals("https", ignoreCase = true) || uri.host.isNullOrBlank()) return null
        return trimmed
    }

    fun scrubCredentials(text: String): String {
        var result = loomioTokenRegex.replace(text, "[redacted]")
        result = bearerRegex.replace(result, "[redacted]")
        result = querySecretRegex.replace(result, "$1[redacted]")
        return result
    }

    fun sanitize(breadcrumb: Breadcrumb): Breadcrumb {
        breadcrumb.message?.let { breadcrumb.message = scrubCredentials(it) }
        val keys = breadcrumb.data.keys.toList()
        for (key in keys) {
            val value = breadcrumb.data[key]
            if (sensitiveKeys.contains(key.lowercase())) {
                breadcrumb.setData(key, "[redacted]")
            } else if (value is String) {
                breadcrumb.setData(key, scrubCredentials(value))
            }
        }
        return breadcrumb
    }

    fun sanitize(event: SentryEvent): SentryEvent {
        event.message?.formatted?.let { formatted ->
            event.message = Message().apply { this.formatted = scrubCredentials(formatted) }
        }
        event.request?.let { req ->
            req.cookies = null
            req.data = null
            req.headers?.let { headers ->
                val filtered = headers.filterKeys { !sensitiveKeys.contains(it.lowercase()) }
                req.headers = filtered
            }
            req.queryString?.let { q ->
                req.queryString = scrubCredentials("?$q").removePrefix("?")
            }
        }
        return event
    }
}
