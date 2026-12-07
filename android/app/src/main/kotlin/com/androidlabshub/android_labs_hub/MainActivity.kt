package com.androidlabshub.android_labs_hub

import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Host Activity of the Flutter app.
 *
 * It exposes the only piece of native code required by the labs:
 * FLAG_SECURE, which blocks screenshots and screen recording while a
 * Flutter screen asks for it (Lab 3 and Lab 6).
 *
 * Flutter side: core/services/screenshot_guard.dart -> MethodChannel
 * "android_labs_hub/main" with the method "setSecure".
 */
class MainActivity : FlutterActivity() {

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_NAME)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    METHOD_SET_SECURE -> {
                        val enabled = call.argument<Boolean>("enabled") ?: false
                        // The window can only be touched on the main thread.
                        runOnUiThread {
                            if (enabled) {
                                window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
                            } else {
                                window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                            }
                        }
                        result.success(true)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    override fun onDestroy() {
        // Never leave FLAG_SECURE on after the activity is gone.
        window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
        super.onDestroy()
    }

    companion object {
        // Must match AppConstants.methodChannelName / methodSetSecure in Dart.
        private const val CHANNEL_NAME = "android_labs_hub/main"
        private const val METHOD_SET_SECURE = "setSecure"
    }
}
