package com.example.mizan

import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    companion object {
        const val EXTRA_OPEN_ASSISTANT = "mizan_open_assistant"
        private const val CHANNEL = "mizan/floating_assistant"
    }

    private var channel: MethodChannel? = null
    private var initialOpenAssistant = false

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        initialOpenAssistant = intent?.getBooleanExtra(EXTRA_OPEN_ASSISTANT, false) == true

        channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
        channel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "canDrawOverlays" -> result.success(Settings.canDrawOverlays(this))
                "requestOverlayPermission" -> {
                    // السماح بيتمنح من شاشة النظام بس — المستخدم يفعّل ويرجع.
                    val intent = Intent(
                        Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                        Uri.parse("package:$packageName")
                    )
                    startActivity(intent)
                    result.success(null)
                }
                "start" -> {
                    if (!Settings.canDrawOverlays(this)) {
                        result.success(false)
                    } else {
                        val serviceIntent = Intent(this, FloatingAssistantService::class.java)
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                            startForegroundService(serviceIntent)
                        } else {
                            startService(serviceIntent)
                        }
                        result.success(true)
                    }
                }
                "stop" -> {
                    stopService(Intent(this, FloatingAssistantService::class.java))
                    result.success(null)
                }
                "isRunning" -> result.success(FloatingAssistantService.isRunning)
                "getInitialOpenAssistant" -> {
                    result.success(initialOpenAssistant)
                    initialOpenAssistant = false
                }
                else -> result.notImplemented()
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        if (intent.getBooleanExtra(EXTRA_OPEN_ASSISTANT, false)) {
            channel?.invokeMethod("openAssistant", null)
        }
    }
}
