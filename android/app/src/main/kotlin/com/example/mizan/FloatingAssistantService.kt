package com.example.mizan

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Intent
import android.graphics.Color
import android.graphics.PixelFormat
import android.graphics.drawable.GradientDrawable
import android.os.Build
import android.os.IBinder
import android.provider.Settings
import android.view.Gravity
import android.view.MotionEvent
import android.view.WindowManager
import android.widget.TextView
import kotlin.math.abs

/**
 * أيقونة «يا ميزان» العائمة فوق أي شاشة — بسماح صريح SYSTEM_ALERT_WINDOW بس.
 *
 * حدود صريحة:
 * - الخدمة مش بتشتغل من غير سماح المستخدم من شاشة إعدادات النظام.
 * - Google Play: الـ overlay + Foreground Service (specialUse) محتاجين
 *   إعلان وتبرير في Play Console، والمراجعة ممكن ترفضهم؛ عشان كده
 *   الميزة اختيارية ومقفولة افتراضياً وتتلغي من إعدادات التطبيق.
 * - شركات زي Xiaomi/Huawei ممكن تقتل الخدمة أو تطلب سماح بدء تلقائي
 *   إضافي، والأيقونة ممكن تختفي بعد إعادة التشغيل.
 * - دوسة تفتح المساعد في وضع الاستماع، سحب للتحريك، دوسة طويلة للإخفاء.
 */
class FloatingAssistantService : Service() {

    private var windowManager: WindowManager? = null
    private var bubble: TextView? = null
    private var params: WindowManager.LayoutParams? = null

    companion object {
        @Volatile
        var isRunning: Boolean = false
        private const val CHANNEL_ID = "mizan_floating_assistant"
        private const val NOTIFICATION_ID = 4711
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onCreate() {
        super.onCreate()
        if (!Settings.canDrawOverlays(this)) {
            stopSelf()
            return
        }
        startForeground(NOTIFICATION_ID, buildNotification())
        showBubble()
        isRunning = true
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        // START_STICKY: النظام يحاول يرجعها لو قتلها، من غير وعد.
        return START_STICKY
    }

    override fun onDestroy() {
        removeBubble()
        isRunning = false
        super.onDestroy()
    }

    private fun buildNotification(): Notification {
        val manager = getSystemService(NotificationManager::class.java)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                CHANNEL_ID,
                "أيقونة يا ميزان العائمة",
                NotificationManager.IMPORTANCE_LOW
            )
            manager?.createNotificationChannel(channel)
        }
        val openIntent = Intent(this, MainActivity::class.java).apply {
            putExtra(MainActivity.EXTRA_OPEN_ASSISTANT, true)
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP
        }
        val pending = PendingIntent.getActivity(
            this, 0, openIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(this, CHANNEL_ID)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(this)
        }
        return builder
            .setContentTitle("يا ميزان جاهز")
            .setContentText("دوس على الأيقونة العائمة عشان تتكلم مع المساعد")
            .setSmallIcon(android.R.drawable.ic_btn_speak_now)
            .setContentIntent(pending)
            .setOngoing(true)
            .build()
    }

    private fun showBubble() {
        windowManager = getSystemService(WindowManager::class.java)
        val size = (56 * resources.displayMetrics.density).toInt()

        val view = TextView(this).apply {
            text = "م"
            textSize = 24f
            setTextColor(Color.WHITE)
            gravity = Gravity.CENTER
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(Color.parseColor("#C57B57"))
                setStroke((2 * resources.displayMetrics.density).toInt(), Color.WHITE)
            }
            elevation = 12f
        }

        val type = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
        } else {
            @Suppress("DEPRECATION")
            WindowManager.LayoutParams.TYPE_PHONE
        }

        val layoutParams = WindowManager.LayoutParams(
            size, size, type,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE,
            PixelFormat.TRANSLUCENT
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            x = 24
            y = 320
        }
        params = layoutParams
        bubble = view

        var downX = 0f
        var downY = 0f
        var startX = 0
        var startY = 0
        var moved = false
        var downAt = 0L

        view.setOnTouchListener { _, event ->
            when (event.action) {
                MotionEvent.ACTION_DOWN -> {
                    downX = event.rawX
                    downY = event.rawY
                    startX = layoutParams.x
                    startY = layoutParams.y
                    moved = false
                    downAt = System.currentTimeMillis()
                    true
                }
                MotionEvent.ACTION_MOVE -> {
                    val dx = (event.rawX - downX).toInt()
                    val dy = (event.rawY - downY).toInt()
                    if (abs(dx) > 12 || abs(dy) > 12) moved = true
                    layoutParams.x = startX + dx
                    layoutParams.y = startY + dy
                    windowManager?.updateViewLayout(view, layoutParams)
                    true
                }
                MotionEvent.ACTION_UP -> {
                    val heldMs = System.currentTimeMillis() - downAt
                    when {
                        !moved && heldMs > 600 -> stopSelf() // دوسة طويلة: إخفاء
                        !moved -> openAssistant()
                    }
                    true
                }
                else -> false
            }
        }

        windowManager?.addView(view, layoutParams)
    }

    private fun openAssistant() {
        val intent = Intent(this, MainActivity::class.java).apply {
            putExtra(MainActivity.EXTRA_OPEN_ASSISTANT, true)
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or
                Intent.FLAG_ACTIVITY_SINGLE_TOP or
                Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        startActivity(intent)
    }

    private fun removeBubble() {
        val view = bubble ?: return
        try {
            windowManager?.removeView(view)
        } catch (_: Exception) {
        }
        bubble = null
    }
}
