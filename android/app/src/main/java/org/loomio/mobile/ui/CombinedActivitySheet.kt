package org.loomio.mobile.ui

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.ListItem
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.launch
import org.loomio.mobile.service.ConnectionStore
import org.loomio.mobile.service.ConnectionStoreUiState

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun CombinedActivitySheet(
    uiState: ConnectionStoreUiState,
    store: ConnectionStore,
    onDismiss: () -> Unit
) {
    val scope = rememberCoroutineScope()

    LaunchedEffect(Unit) {
        store.loadActivity(reset = true)
    }

    Scaffold(
        topBar = {
            TopAppBar(
                title = { Text("Activity") },
                navigationIcon = {
                    TextButton(onClick = onDismiss) { Text("Done") }
                },
                actions = {
                    TextButton(onClick = { scope.launch { store.loadActivity(reset = true) } }) {
                        Text("Refresh")
                    }
                }
            )
        }
    ) { padding ->
        val itemsList = uiState.combinedActivity
        val isLoading = uiState.connections.any { it.isLoadingActivity }

        LazyColumn(
            modifier = Modifier
                .fillMaxSize()
                .padding(padding)
        ) {
            uiState.connections.forEach { conn ->
                conn.activityError?.let { err ->
                    item(key = "err-${conn.host.id}") {
                        ListItem(
                            headlineContent = { Text(conn.host.displayName) },
                            supportingContent = { Text(err, color = MaterialTheme.colorScheme.error) }
                        )
                    }
                }
            }

            items(itemsList, key = { it.key }) { entry ->
                ListItem(
                    headlineContent = {
                        Text(
                            text = entry.activity.displayTitle,
                            fontWeight = if (entry.activity.viewed) FontWeight.Normal else FontWeight.SemiBold
                        )
                    },
                    supportingContent = {
                        Column {
                            Text(entry.host.displayName, style = MaterialTheme.typography.labelSmall)
                            entry.activity.actorName?.let {
                                Text(it, style = MaterialTheme.typography.bodySmall)
                            }
                        }
                    },
                    modifier = Modifier.clickable {
                        scope.launch { store.openActivity(entry) }
                    }
                )
                HorizontalDivider()
            }

            if (isLoading) {
                item {
                    Column(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(24.dp),
                        horizontalAlignment = Alignment.CenterHorizontally
                    ) {
                        CircularProgressIndicator()
                    }
                }
            } else if (itemsList.isEmpty()) {
                item {
                    Text(
                        "No recent activity",
                        modifier = Modifier.padding(24.dp),
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
            }
        }
    }
}
