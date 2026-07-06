package com.invoice.maker

import android.content.Intent
import android.net.Uri
import androidx.annotation.NonNull
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import NativeAdFactory
import io.flutter.plugins.googlemobileads.GoogleMobileAdsPlugin
import android.os.Bundle
import com.facebook.FacebookSdk
import com.facebook.appevents.AppEventsLogger
import io.flutter.embedding.android.FlutterFragmentActivity

class MainActivity: FlutterFragmentActivity() {
    private val CHANNEL = "whatsapp_sender"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        FacebookSdk.sdkInitialize(applicationContext)
        AppEventsLogger.activateApp(application)
    }

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)


        GoogleMobileAdsPlugin.registerNativeAdFactory(
            flutterEngine,
            "nativeAd",
            NativeAdFactory(this)
        )

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
                call, result ->
            if (call.method == "sendPdf") {
                val filePath = call.argument<String>("filePath")
                sendPdfToWhatsApp(filePath)
                result.success(null)
            } else {
                result.notImplemented()
            }
        }
    }

    private fun sendPdfToWhatsApp(filePath: String?) {
        if (filePath != null) {
            val file = File(filePath)
            if (file.exists()) {
                // Create content URI using FileProvider
                val contentUri: Uri = FileProvider.getUriForFile(this, "${packageName}.fileprovider", file)

                // Create intent to send PDF
                val intent = Intent(Intent.ACTION_SEND).apply {
                    type = "application/pdf"
                    putExtra(Intent.EXTRA_STREAM, contentUri)
                    addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION) // Grant temporary permission
                    setPackage("com.whatsapp") // Target WhatsApp
                }

                // Check if there's an app that can handle the intent
                if (intent.resolveActivity(packageManager) != null) {
                    startActivity(Intent.createChooser(intent, "Send PDF"))
                } else {
                    // Handle the case where WhatsApp is not installed
                    // Optionally show a message to the user
                }
            } else {
                // Handle the case where the file doesn't exist
                // Optionally show a message to the user
            }
        }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        super.cleanUpFlutterEngine(flutterEngine)

        // TODO: Unregister the ListTileNativeAdFactory
        GoogleMobileAdsPlugin.unregisterNativeAdFactory(flutterEngine, "nativeAd")
    }
}
