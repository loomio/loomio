package org.loomio.mobile.ui

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Add
import androidx.compose.material.icons.filled.CheckCircle
import androidx.compose.material.icons.filled.Language
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.ListItem
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.launch
import org.loomio.mobile.BuildConfig
import org.loomio.mobile.service.ConnectionStore
import org.loomio.mobile.service.ConnectionStoreUiState

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun SettingsScreen(
    uiState: ConnectionStoreUiState,
    store: ConnectionStore,
    fcmToken: String?,
    onLaunchBrowser: (String) -> Unit,
    onAddServer: () -> Unit,
    onDismiss: () -> Unit
) {
    val scope = rememberCoroutineScope()
    var confirmDisconnect by remember { mutableStateOf(false) }
    val active = uiState.selectedConnection

    Scaffold(
        topBar = {
            TopAppBar(
                title = { Text("Settings") },
                navigationIcon = {
                    TextButton(onClick = onDismiss) { Text("Done") }
                }
            )
        }
    ) { padding ->
        LazyColumn(
            modifier = Modifier
                .fillMaxSize()
                .padding(padding)
                .padding(horizontal = 16.dp),
            verticalArrangement = Arrangement.spacedBy(8.dp)
        ) {
            item {
                Text(
                    "Loomio servers",
                    style = MaterialTheme.typography.titleSmall,
                    color = MaterialTheme.colorScheme.primary,
                    modifier = Modifier.padding(top = 12.dp)
                )
            }

            items(uiState.connections, key = { it.host.id }) { server ->
                val isActive = server.host.id == uiState.selectedHostId
                ListItem(
                    headlineContent = { Text(server.host.displayName) },
                    supportingContent = when {
                        server.needsReauthentication -> ({ Text("Reconnect required", color = MaterialTheme.colorScheme.error) })
                        isActive -> ({ Text("Active") })
                        else -> null
                    },
                    leadingContent = {
                        Icon(
                            imageVector = if (isActive) Icons.Default.CheckCircle else Icons.Default.Language,
                            contentDescription = null
                        )
                    },
                    modifier = Modifier.clickable { store.select(server.host.id) }
                )
            }

            item {
                ListItem(
                    headlineContent = { Text("Add a Loomio server") },
                    leadingContent = { Icon(Icons.Default.Add, contentDescription = null) },
                    modifier = Modifier.clickable { onAddServer() }
                )
                HorizontalDivider()
            }

            if (active != null) {
                item {
                    Column(
                        modifier = Modifier.padding(vertical = 8.dp),
                        verticalArrangement = Arrangement.spacedBy(8.dp)
                    ) {
                        Text(
                            "Current server",
                            style = MaterialTheme.typography.titleSmall,
                            color = MaterialTheme.colorScheme.primary
                        )
                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            horizontalArrangement = Arrangement.SpaceBetween
                        ) {
                            Text("Host")
                            Text(active.host.displayName, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            horizontalArrangement = Arrangement.SpaceBetween
                        ) {
                            Text("Secure connection")
                            Text("HTTPS", color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }

                        if (active.needsReauthentication) {
                            Spacer(Modifier.height(4.dp))
                            Text(
                                "This device's authorization expired or was revoked. Sign in again to resume push notifications.",
                                color = MaterialTheme.colorScheme.error,
                                style = MaterialTheme.typography.bodySmall
                            )
                            Button(
                                enabled = !active.isReconnecting,
                                onClick = {
                                    scope.launch {
                                        store.reconnect(
                                            hostId = active.host.id,
                                            launchBrowser = onLaunchBrowser,
                                            fcmToken = fcmToken,
                                            environment = BuildConfig.PUSH_ENVIRONMENT
                                        )
                                    }
                                }
                            ) {
                                Text(if (active.isReconnecting) "Reconnecting..." else "Sign in again to reconnect")
                            }
                        } else {
                            active.pushRegistrationError?.let { err ->
                                Spacer(Modifier.height(4.dp))
                                Text(err, color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodySmall)
                            }

                            if (active.pushRegistered) {
                                Button(
                                    enabled = !active.isUpdatingPush,
                                    onClick = {
                                        scope.launch {
                                            store.sendTestPush(
                                                hostId = active.host.id,
                                                fcmToken = fcmToken,
                                                environment = BuildConfig.PUSH_ENVIRONMENT
                                            )
                                        }
                                    }
                                ) {
                                    Text("Send test notification")
                                }
                            }
                        }

                        Spacer(Modifier.height(8.dp))
                        Text(
                            "Privacy",
                            style = MaterialTheme.typography.titleSmall,
                            color = MaterialTheme.colorScheme.primary
                        )
                        Text(
                            "Loomio's push relay never sees your discussions, titles, or notification text. Notifications are fetched directly from your Loomio server over HTTPS.",
                            style = MaterialTheme.typography.bodySmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )

                        Spacer(Modifier.height(12.dp))
                        Button(
                            modifier = Modifier.fillMaxWidth(),
                            colors = ButtonDefaults.buttonColors(
                                containerColor = MaterialTheme.colorScheme.error
                            ),
                            enabled = !active.isDisconnecting,
                            onClick = { confirmDisconnect = true }
                        ) {
                            Text("Disconnect ${active.host.displayName}")
                        }
                    }
                }
            }
        }
    }

    if (confirmDisconnect && active != null) {
        AlertDialog(
            onDismissRequest = { confirmDisconnect = false },
            title = { Text("Disconnect from ${active.host.displayName}?") },
            text = {
                Text("Disconnecting removes this host's stored session and website data from this device. Your other servers stay connected.")
            },
            confirmButton = {
                Button(
                    colors = ButtonDefaults.buttonColors(containerColor = MaterialTheme.colorScheme.error),
                    onClick = {
                        confirmDisconnect = false
                        scope.launch {
                            store.disconnect(active.host.id)
                            onDismiss()
                        }
                    }
                ) {
                    Text("Disconnect and remove data")
                }
            },
            dismissButton = {
                TextButton(onClick = { confirmDisconnect = false }) { Text("Cancel") }
            }
        )
    }
}
