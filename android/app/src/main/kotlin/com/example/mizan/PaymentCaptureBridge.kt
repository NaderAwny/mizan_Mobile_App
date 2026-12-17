package com.example.mizan

import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.MethodChannel

/**
 * جسر بين PaymentNotificationListenerService وطبقة Flutter.
 *
 * الخصوصية: الإشعارات الملتقطة بتفضل في الذاكرة فقط لحد ما Flutter
 * يستهلكها ويحلّلها على الجهاز. النص الخام لا يتحفظ على القرص
 * ولا يترفع للسيرفر أبداً. لو العملية اتقتلت قبل الاستهلاك،
 * الإشعار بيضيع — مقبول مقابل عدم حفظ نص مالي خام.
 */
object PaymentCaptureBridge {

    const val CHANNEL = "mizan/payment_capture"

    private val mainHandler = Handler(Looper.getMainLooper())
    private var channel: MethodChannel? = null
    private val pendingNotifications = ArrayDeque<Map<String, Any?>>()
    private var pendingSharedText: String? = null

    private const val MAX_PENDING = 50

    @Synchronized
    fun attach(methodChannel: MethodChannel) {
        channel = methodChannel
    }

    @Synchronized
    fun detach() {
        channel = null
    }

    /** يُستدعى من الـ Listener بعد فلترة الحزمة. */
    fun onPaymentNotification(payload: Map<String, Any?>) {
        val activeChannel: MethodChannel?
        synchronized(this) {
            activeChannel = channel
            if (activeChannel == null) {
                if (pendingNotifications.size >= MAX_PENDING) {
                    pendingNotifications.removeFirst()
                }
                pendingNotifications.addLast(payload)
                return
            }
        }
        mainHandler.post {
            activeChannel.invokeMethod("onPaymentNotification", payload)
        }
    }

    /** نص تحويل مشارك (Share) وصل قبل ما Flutter يجهز أو وهو شغال. */
    fun onSharedText(text: String) {
        val activeChannel: MethodChannel?
        synchronized(this) {
            activeChannel = channel
            if (activeChannel == null) {
                pendingSharedText = text
                return
            }
        }
        mainHandler.post {
            activeChannel.invokeMethod("onSharedText", text)
        }
    }

    @Synchronized
    fun consumePendingNotifications(): List<Map<String, Any?>> {
        val items = pendingNotifications.toList()
        pendingNotifications.clear()
        return items
    }

    @Synchronized
    fun consumeSharedText(): String? {
        val text = pendingSharedText
        pendingSharedText = null
        return text
    }
}
