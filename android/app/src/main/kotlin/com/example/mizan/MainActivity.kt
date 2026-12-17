package com.example.mizan

import android.content.ComponentName
import android.content.Intent
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * MainActivity — بيستقبل طلبات الوصول السريع (Shortcut / Tile / Widget)
 * وبيوصّلها لطبقة Flutter عبر MethodChannel باسم mizan/quick_access.
 *
 * الفتح البارد: الطلب بيتحفظ وFlutter بيستهلكه بـ consumeInitialAutoListen.
 * الفتح الدافئ (onNewIntent): بيتبعت فوراً بـ openAssistantAutoListen.
 */
class MainActivity : FlutterActivity() {

    private var pendingAutoListen: Boolean = false
    private var quickAccessChannel: MethodChannel? = null
    private var paymentCaptureChannel: MethodChannel? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        pendingAutoListen = isAutoListenIntent(intent)
        handlePaymentIntent(intent)

        quickAccessChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            QUICK_ACCESS_CHANNEL
        )
        quickAccessChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "consumeInitialAutoListen" -> {
                    val pending = pendingAutoListen
                    pendingAutoListen = false
                    result.success(pending)
                }
                else -> result.notImplemented()
            }
        }

        // التقاط إشعارات المحافظ (Sprint 3) — mizan/payment_capture
        paymentCaptureChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            PaymentCaptureBridge.CHANNEL
        )
        PaymentCaptureBridge.attach(paymentCaptureChannel!!)
        paymentCaptureChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "isListenerEnabled" -> result.success(isListenerEnabled())
                "openListenerSettings" -> {
                    openListenerSettings()
                    result.success(null)
                }
                "consumePendingNotifications" ->
                    result.success(PaymentCaptureBridge.consumePendingNotifications())
                "consumeSharedText" ->
                    result.success(PaymentCaptureBridge.consumeSharedText())
                else -> result.notImplemented()
            }
        }
    }

    override fun onDestroy() {
        PaymentCaptureBridge.detach()
        super.onDestroy()
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        if (isAutoListenIntent(intent)) {
            val channel = quickAccessChannel
            if (channel != null) {
                channel.invokeMethod("openAssistantAutoListen", null)
            } else {
                pendingAutoListen = true
            }
        }
        handlePaymentIntent(intent)
    }

    /**
     * نوايا Sprint 3: نص تحويل مشارك (ACTION_SEND) أو فتح Inbox
     * "عمليات وصلت" من إشعار الالتقاط المحلي.
     */
    private fun handlePaymentIntent(intent: Intent?) {
        if (intent == null) return
        if (intent.action == Intent.ACTION_SEND &&
            intent.type?.startsWith("text/") == true
        ) {
            val sharedText = intent.getStringExtra(Intent.EXTRA_TEXT)
            if (!sharedText.isNullOrBlank()) {
                PaymentCaptureBridge.onSharedText(sharedText)
            }
        }
        if (intent.getBooleanExtra(EXTRA_OPEN_IMPORTED_PAYMENTS, false)) {
            paymentCaptureChannel?.invokeMethod("openImportedPayments", null)
        }
    }

    /** هل المستخدم فعّل "الوصول للإشعارات" لميزان من إعدادات النظام؟ */
    private fun isListenerEnabled(): Boolean {
        val enabled = Settings.Secure.getString(
            contentResolver,
            "enabled_notification_listeners"
        ) ?: return false
        val component = ComponentName(
            this,
            PaymentNotificationListenerService::class.java
        ).flattenToString()
        return enabled.split(":").any { it.equals(component, ignoreCase = true) }
    }

    private fun openListenerSettings() {
        try {
            startActivity(Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS))
        } catch (_: Exception) {
            // بعض الأجهزة المعدّلة ما فيهاش الشاشة دي مباشرة
            startActivity(Intent(Settings.ACTION_SETTINGS))
        }
    }

    private fun isAutoListenIntent(intent: Intent?): Boolean {
        if (intent == null) return false
        return intent.action == ACTION_ASSISTANT_AUTO_LISTEN ||
            intent.getBooleanExtra(EXTRA_AUTO_LISTEN, false)
    }

    companion object {
        const val QUICK_ACCESS_CHANNEL = "mizan/quick_access"
        const val ACTION_ASSISTANT_AUTO_LISTEN =
            "com.nader.mizan.action.ASSISTANT_AUTO_LISTEN"
        const val EXTRA_AUTO_LISTEN = "auto_listen"
        const val EXTRA_OPEN_IMPORTED_PAYMENTS = "open_imported_payments"
    }
}
