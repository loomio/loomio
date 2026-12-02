package org.loomio.mobile.service

import android.content.Context
import android.content.SharedPreferences
import androidx.security.crypto.EncryptedSharedPreferences
import androidx.security.crypto.MasterKey
import kotlinx.serialization.encodeToString
import kotlinx.serialization.json.Json
import org.loomio.mobile.model.StoredDeviceCredential

interface CredentialStore {
    fun load(hostId: String): StoredDeviceCredential?
    fun save(credential: StoredDeviceCredential, hostId: String)
    fun delete(hostId: String)
}

class EncryptedCredentialStore(context: Context) : CredentialStore {
    private val json = Json { ignoreUnknownKeys = true }
    private val prefs: SharedPreferences = EncryptedSharedPreferences.create(
        context,
        "org.loomio.mobile.credentials",
        MasterKey.Builder(context)
            .setKeyScheme(MasterKey.KeyScheme.AES256_GCM)
            .build(),
        EncryptedSharedPreferences.PrefKeyEncryptionScheme.AES256_SIV,
        EncryptedSharedPreferences.PrefValueEncryptionScheme.AES256_GCM
    )

    override fun load(hostId: String): StoredDeviceCredential? {
        val raw = prefs.getString(key(hostId), null) ?: return null
        return runCatching { json.decodeFromString<StoredDeviceCredential>(raw) }.getOrNull()
    }

    override fun save(credential: StoredDeviceCredential, hostId: String) {
        prefs.edit().putString(key(hostId), json.encodeToString(credential)).apply()
    }

    override fun delete(hostId: String) {
        prefs.edit().remove(key(hostId)).apply()
    }

    private fun key(hostId: String): String = "device_$hostId"
}
