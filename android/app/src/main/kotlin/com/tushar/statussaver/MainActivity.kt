package com.tushar.statussaver

import android.content.ActivityNotFoundException
import android.content.Intent
import android.media.MediaScannerConnection
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "status_saver/media_scanner"
        ).setMethodCallHandler { call, result ->
            if (call.method == "scanFile") {
                val path = call.argument<String>("path")
                if (path.isNullOrEmpty()) {
                    result.error("INVALID_PATH", "Path missing", null)
                    return@setMethodCallHandler
                }

                MediaScannerConnection.scanFile(
                    this,
                    arrayOf(path),
                    null,
                    null
                )
                result.success(true)
            } else {
                result.notImplemented()
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "status_saver/whatsapp"
        ).setMethodCallHandler { call, result ->
            if (call.method == "shareToWhatsApp") {
                val path = call.argument<String>("filePath")
                val mimeType = call.argument<String>("mimeType") ?: "*/*"
                val business = call.argument<Boolean>("business") ?: false

                if (path.isNullOrEmpty()) {
                    result.success(false)
                    return@setMethodCallHandler
                }

                val opened = openWhatsApp(path, mimeType, business)
                result.success(opened)
            } else {
                result.notImplemented()
            }
        }
    }

    private fun openWhatsApp(filePath: String, mimeType: String, business: Boolean): Boolean {
        val file = File(filePath)
        if (!file.exists()) {
            return false
        }

        val uri = FileProvider.getUriForFile(
            this,
            "$packageName.fileprovider",
            file
        )

        val packageName = if (business) "com.whatsapp.w4b" else "com.whatsapp"
        val intent = Intent(Intent.ACTION_SEND).apply {
            type = mimeType
            setPackage(packageName)
            putExtra(Intent.EXTRA_STREAM, uri)
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }

        return try {
            startActivity(intent)
            true
        } catch (firstError: ActivityNotFoundException) {
            if (business) {
                false
            } else {
                try {
                    intent.setPackage("com.whatsapp.w4b")
                    startActivity(intent)
                    true
                } catch (_: ActivityNotFoundException) {
                    false
                }
            }
        }
    }
}
