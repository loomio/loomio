package org.loomio.mobile.service

import org.loomio.mobile.model.ConnectedHost

data class ResolvedNotificationContent(
    val title: String,
    val subtitle: String?,
    val body: String,
    val destinationPath: String?
)

class NotificationContentResolver(
    private val connectionStore: ConnectionStore,
    private val authentication: MobileAuthenticationProviding
) {
    suspend fun resolve(registrationId: String?, kind: String?): ResolvedNotificationContent? {
        if (kind == "test") {
            return ResolvedNotificationContent(
                title = "Loomio notifications are working",
                subtitle = null,
                body = "This device is ready for Loomio updates.",
                destinationPath = null
            )
        }
        if (registrationId.isNullOrBlank()) return null

        val state = connectionStore.uiState.value
        val matching = state.connections.firstOrNull {
            it.registrationId.equals(registrationId, ignoreCase = true)
        } ?: return null

        return try {
            val page = connectionStore.withAuthorizedAccess(matching.host) { accessToken, config ->
                authentication.activity(
                    accessToken = accessToken,
                    configuration = config,
                    limit = 5
                )
            }
            val item = page.activity.firstOrNull { !it.viewed } ?: page.activity.firstOrNull()
                ?: return null
            val destinationPath = item.destinationUrl(matching.host)?.let { item.url }
            ResolvedNotificationContent(
                title = item.displayTitle,
                subtitle = if (state.connections.size > 1) matching.host.displayName else null,
                body = item.notificationBody,
                destinationPath = destinationPath
            )
        } catch (_: Exception) {
            null
        }
    }
}
