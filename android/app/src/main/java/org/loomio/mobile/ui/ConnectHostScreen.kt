package org.loomio.mobile.ui

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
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
import org.loomio.mobile.service.ConnectionStore
import org.loomio.mobile.service.ConnectionStoreUiState

private val PRESET_HOSTS = listOf(
    "loomio.com" to "https://www.loomio.com",
    "loomio.eu" to "https://loomio.eu",
    "loomio.nz" to "https://loomio.nz"
)

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun ConnectHostScreen(
    uiState: ConnectionStoreUiState,
    store: ConnectionStore,
    onLaunchBrowser: (String) -> Unit,
    isSheet: Boolean,
    onDismiss: () -> Unit
) {
    var hostInput by remember { mutableStateOf("") }
    val scope = rememberCoroutineScope()

    Scaffold(
        topBar = {
            TopAppBar(
                title = { Text("Connect to Loomio") },
                navigationIcon = {
                    if (isSheet) {
                        TextButton(onClick = onDismiss) { Text("Cancel") }
                    }
                }
            )
        }
    ) { padding ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(padding)
                .padding(20.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            Text(
                "Choose a Loomio server or enter your organization's HTTPS address.",
                style = MaterialTheme.typography.bodyMedium
            )

            for ((label, origin) in PRESET_HOSTS) {
                OutlinedButton(
                    modifier = Modifier.fillMaxWidth(),
                    onClick = { store.proposeConnection(origin) }
                ) {
                    Text(label)
                }
            }

            Spacer(Modifier.height(8.dp))

            OutlinedTextField(
                value = hostInput,
                onValueChange = { hostInput = it },
                label = { Text("Custom Loomio host") },
                placeholder = { Text("https://loomio.example.org") },
                singleLine = true,
                modifier = Modifier.fillMaxWidth()
            )

            Button(
                modifier = Modifier.fillMaxWidth(),
                enabled = hostInput.isNotBlank() && !uiState.isConnecting,
                onClick = { store.proposeConnection(hostInput) }
            ) {
                Text("Connect")
            }

            if (uiState.connectionError != null && uiState.connectionProposal == null) {
                Text(
                    text = uiState.connectionError,
                    color = MaterialTheme.colorScheme.error,
                    style = MaterialTheme.typography.bodySmall
                )
            }
        }
    }

    val proposal = uiState.connectionProposal
    if (proposal != null) {
        AlertDialog(
            onDismissRequest = { if (!uiState.isConnecting) store.cancelConnectionProposal() },
            title = { Text("Connect to Loomio server?") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    Text("Sign in to ${proposal.origin} in your browser.")
                    if (uiState.isConnecting) {
                        Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                            CircularProgressIndicator()
                            Text("Waiting for sign-in…")
                        }
                    }
                    uiState.connectionError?.let { err ->
                        Text(err, color = MaterialTheme.colorScheme.error)
                    }
                }
            },
            confirmButton = {
                Button(
                    enabled = !uiState.isConnecting,
                    onClick = { scope.launch { store.confirmConnection(onLaunchBrowser) } }
                ) {
                    Text("Continue")
                }
            },
            dismissButton = {
                TextButton(
                    enabled = !uiState.isConnecting,
                    onClick = { store.cancelConnectionProposal() }
                ) {
                    Text("Cancel")
                }
            }
        )
    }
}
