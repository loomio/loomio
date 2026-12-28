package org.loomio.mobile.service

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import androidx.core.app.NotificationCompat
import com.google.firebase.messaging.FirebaseMessagingService
import com.google.firebase.messaging.RemoteMessage
import java.util.concurrent.atomic.AtomicLong
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.launch
import org.loomio.mobile.BuildConfig
import org.loomio.mobile.LoomioApp
import org.loomio.mobile.MainActivity
import org.loomio.mobile.R

class LoomioFirebaseMessagingService : FirebaseMessagingService() {
    private val serviceScope = CoroutineScope(SupervisorJob() + Dispatchers.IO)

    override fun onNewToken(token: String) {
        val app = application as? LoomioApp ?: return
        app.setFcmToken(token)
        serviceScope.launch {
            app.connectionStore.registerPushIfPossible(token, BuildConfig.PUSH_ENVIRONMENT)
        }
    }

    override fun onMessageReceived(message: RemoteMessage) {
        val app = application as? LoomioApp ?: return
        val registrationId = message.data["registration_id"]
        val eventId = message.data["event_id"]
        val kind = message.data["kind"]

        CrashReporting.recordBreadcrumb(
            category = "push",
            message = "FCM message received (kind=${kind ?: "unknown"}, has_registration_id=${registrationId != null})"
        )
        app.connectionStore.recordForegroundNotification(registrationId)

        serviceScope.launch {
            val resolver = NotificationContentResolver(app.connectionStore, app.authService)
            val resolved = resolver.resolve(registrationId, kind)
            val title = resolved?.title ?: "New Loomio activity"
            val body = resolved?.body ?: "Open Loomio to view it."
            showNotification(
                title = title,
                subtitle = resolved?.subtitle,
                body = body,
                registrationId = registrationId,
                destinationPath = resolved?.destinationPath,
                kind = kind,
                notificationId = (eventId ?: registrationId ?: "loomio").hashCode()
            )
        }
    }

    private fun showNotification(
        title: String,
        subtitle: String?,
        body: String,
        registrationId: String?,
        destinationPath: String?,
        kind: String?,
        notificationId: Int
    ) {
        val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        ensureChannel(this, manager)

        val now = System.currentTimeMillis()
        val previous = lastAlertAtMs.get()
        val silent = kind != "test" && (now - previous) < ALERT_COOLDOWN_MS
        if (!silent) {
            lastAlertAtMs.set(now)
        }

        val groupKey = "loomio_group_${registrationId ?: "default"}"

        val intent = Intent(this, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP
            putExtra(EXTRA_REGISTRATION_ID, registrationId)
            putExtra(EXTRA_DESTINATION_PATH, destinationPath)
        }
        val pendingIntent = PendingIntent.getActivity(
            this,
            notificationId,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        val builder = NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_notification)
            .setContentTitle(title)
            .setContentText(body)
            .setStyle(NotificationCompat.BigTextStyle().bigText(body))
            .setPriority(NotificationCompat.PRIORITY_HIGH)
            .setAutoCancel(true)
            .setGroup(groupKey)
            .setGroupAlertBehavior(NotificationCompat.GROUP_ALERT_CHILDREN)
            .setSilent(silent)
            .setContentIntent(pendingIntent)

        if (!subtitle.isNullOrBlank()) {
            builder.setSubText(subtitle)
        }

        manager.notify(notificationId, builder.build())

        val summaryIntent = Intent(this, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP
            putExtra(EXTRA_REGISTRATION_ID, registrationId)
        }
        val summaryPendingIntent = PendingIntent.getActivity(
            this,
            groupKey.hashCode(),
            summaryIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        val summary = NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_notification)
            .setContentTitle(getString(R.string.app_name))
            .setContentText(title)
            .setGroup(groupKey)
            .setGroupSummary(true)
            .setGroupAlertBehavior(NotificationCompat.GROUP_ALERT_CHILDREN)
            .setSilent(true)
            .setAutoCancel(true)
            .setContentIntent(summaryPendingIntent)
            .build()
        manager.notify(groupKey.hashCode(), summary)
    }

    companion object {
        const val CHANNEL_ID = "loomio_activity"
        const val EXTRA_REGISTRATION_ID = "org.loomio.mobile.EXTRA_REGISTRATION_ID"
        const val EXTRA_DESTINATION_PATH = "org.loomio.mobile.EXTRA_DESTINATION_PATH"
        private const val ALERT_COOLDOWN_MS = 15_000L
        private val lastAlertAtMs = AtomicLong(0L)

        fun ensureChannel(context: Context, manager: NotificationManager) {
            val channel = NotificationChannel(
                CHANNEL_ID,
                context.getString(R.string.notification_channel_name),
                NotificationManager.IMPORTANCE_HIGH
            ).apply {
                description = context.getString(R.string.notification_channel_description)
            }
            manager.createNotificationChannel(channel)
        }
    }
}
