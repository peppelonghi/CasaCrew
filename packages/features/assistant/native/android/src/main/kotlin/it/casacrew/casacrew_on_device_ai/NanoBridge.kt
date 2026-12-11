package it.casacrew.casacrew_on_device_ai

import android.os.Build
import android.util.Log
import androidx.annotation.Keep
import com.google.mlkit.genai.common.DownloadStatus
import com.google.mlkit.genai.common.FeatureStatus
import com.google.mlkit.genai.prompt.Generation
import com.google.mlkit.genai.prompt.TextPart
import com.google.mlkit.genai.prompt.generateContentRequest

/**
 * Passi del download del modello, ricevuti da Dart: JNIgen genera
 * `DownloadListener.implement(...)`, così l'interfaccia si implementa in Dart.
 */
@Keep
interface DownloadListener {
    @Keep fun onStarted()

    @Keep fun onProgress(bytes: Long)

    @Keep fun onCompleted()

    @Keep fun onFailed(message: String)
}

/**
 * Gemini Nano sul dispositivo tramite ML Kit GenAI (Prompt API).
 *
 * Da Dart si usa con i binding generati da JNIgen (tool/jnigen.dart): le
 * funzioni `suspend` diventano `Future`. `@Keep` evita che R8 tolga classe e
 * metodi nelle build release, visto che da Kotlin nessuno li chiama.
 */
@Keep
class NanoBridge {
    private val model by lazy { Generation.getClient() }

    /** "available" | "downloadable" | "downloading" | "unavailable". */
    @Keep
    suspend fun status(): String = try {
        when (model.checkStatus()) {
            FeatureStatus.AVAILABLE -> "available"
            FeatureStatus.DOWNLOADABLE -> "downloadable"
            FeatureStatus.DOWNLOADING -> "downloading"
            else -> "unavailable"
        }
    } catch (e: Exception) {
        Log.w(TAG, "status: ${e.message}", e)
        "unavailable"
    }

    /** Scarica il modello raccontando i passi a [listener]; finisce a download concluso. */
    @Keep
    suspend fun download(listener: DownloadListener) {
        try {
            model.download().collect { status ->
                when (status) {
                    is DownloadStatus.DownloadStarted -> {
                        Log.i(TAG, "download: started")
                        listener.onStarted()
                    }
                    is DownloadStatus.DownloadProgress -> {
                        Log.i(TAG, "download: ${status.totalBytesDownloaded} bytes")
                        listener.onProgress(status.totalBytesDownloaded)
                    }
                    is DownloadStatus.DownloadCompleted -> {
                        Log.i(TAG, "download: completed")
                        listener.onCompleted()
                    }
                    is DownloadStatus.DownloadFailed -> {
                        Log.w(TAG, "download: failed", status.e)
                        listener.onFailed(status.e.message ?: "download failed")
                    }
                }
            }
        } catch (e: Exception) {
            Log.w(TAG, "download: ${e.message}", e)
            listener.onFailed(e.message ?: e.javaClass.simpleName)
        }
    }

    /**
     * Il testo generato per [prompt]. Gli errori di AICore (BUSY, quota,
     * BACKGROUND_USE_BLOCKED…) arrivano a Dart come eccezione.
     */
    @Keep
    suspend fun generate(prompt: String, temperature: Float): String {
        val response = model.generateContent(
            generateContentRequest(TextPart(prompt)) {
                this.temperature = temperature
            },
        )
        return response.candidates.firstOrNull()?.text.orEmpty()
    }

    @Keep
    fun deviceModel(): String = "${Build.MANUFACTURER} ${Build.MODEL}"

    @Keep
    fun sdkInt(): Int = Build.VERSION.SDK_INT

    /** Emulatore Android: lì Gemini Nano non c'è mai. */
    @Keep
    fun isEmulator(): Boolean =
        Build.FINGERPRINT.startsWith("generic") ||
            Build.FINGERPRINT.contains("emulator") ||
            Build.MODEL.contains("sdk_gphone") ||
            Build.MODEL.contains("Emulator") ||
            Build.MODEL.contains("Android SDK built for") ||
            Build.HARDWARE.contains("ranchu") ||
            Build.HARDWARE.contains("goldfish")

    private companion object {
        const val TAG = "Nano"
    }
}
