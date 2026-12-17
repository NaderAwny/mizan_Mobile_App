package com.example.mizan

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.os.Build
import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import androidx.core.app.NotificationCompat

/**
 * التقاط إشعارات المحافظ/البنوك بموافقة صريحة من المستخدم
 * (إعدادات النظام ← الوصول للإشعارات).
 *
 * قواعد الخصوصية الصارمة:
 * 1) الفلترة باسم الحزمة أول حاجة — أي تطبيق بره القائمة بيترفض
 *    قبل قراءة عنوانه أو نصه أصلاً.
 * 2) النص بيعدي في الذاكرة لطبقة Flutter للتحليل على الجهاز،
 *    ولا يتحفظ على القرص ولا يترفع للسيرفر.
 * 3) الـ Parser في Dart بيرفض OTP وأي إشعار غير مالي أو ملتبس.
 *
 * تحذير صيانة: أسماء الحزم تحت لازم تتحقق على أجهزة حقيقية
 * (إعدادات ← التطبيقات ← اسم الحزمة) قبل أي إطلاق، لأنها ممكن
 * تتغير بين إصدارات التطبيقات والمناطق. القائمة دي نقطة بداية
 * للتجربة، مش مصدر موثّق نهائي.
 */
class PaymentNotificationListenerService : NotificationListenerService() {

    override fun onNotificationPosted(sbn: StatusBarNotification?) {
        if (sbn == null) return

        // 1) فلترة الحزمة قبل لمس أي محتوى
        val provider = PROVIDER_BY_PACKAGE[sbn.packageName] ?: return
        if (sbn.packageName == packageName) return

        // 2) تجاهل الإشعارات المستمرة/الملخصات الجماعية
        if (sbn.isOngoing) return
        val notification = sbn.notification ?: return
        if (notification.flags and Notification.FLAG_GROUP_SUMMARY != 0) return

        val extras = notification.extras ?: return
        val title = extras.getCharSequence(Notification.EXTRA_TITLE)
            ?.toString()?.trim().orEmpty()
        val body = (extras.getCharSequence(Notification.EXTRA_BIG_TEXT)
            ?: extras.getCharSequence(Notification.EXTRA_TEXT))
            ?.toString()?.trim().orEmpty()
        if (title.isEmpty() && body.isEmpty()) return

        PaymentCaptureBridge.onPaymentNotification(
            mapOf(
                "provider" to provider,
                "title" to title,
                "body" to body,
                "postedAt" to sbn.postTime
            )
        )

        // تنبيه محلي خفيف من غير مبلغ/اسم (خصوصية شاشة القفل):
        // بيفتح Inbox "عمليات وصلت" بعد ما Flutter يحلّل ويرفع.
        showCaptureNotification(provider)
    }

    private fun showCaptureNotification(provider: String) {
        try {
            val manager =
                getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                val channel = NotificationChannel(
                    CAPTURE_CHANNEL_ID,
                    "عمليات وصلت",
                    NotificationManager.IMPORTANCE_DEFAULT
                ).apply {
                    description = "تنبيه بتحويل جديد لسه ما اتسجلش ومستني تأكيدك"
                }
                manager.createNotificationChannel(channel)
            }

            val intent = Intent(this, MainActivity::class.java).apply {
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or
                    Intent.FLAG_ACTIVITY_CLEAR_TOP
                putExtra(MainActivity.EXTRA_OPEN_IMPORTED_PAYMENTS, true)
            }
            val pendingIntent = PendingIntent.getActivity(
                this,
                provider.hashCode(),
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )

            // من غير مبلغ/اسم عمداً (شاشة القفل): حالة + خطوة واحدة بس.
            val body =
                "لقطنا تحويل من محفظتك أو البنك ولسه ما اتسجلش. " +
                    "افتح ميزان وراجعه عشان تأكد تسجيله."
            val notification = NotificationCompat.Builder(this, CAPTURE_CHANNEL_ID)
                .setSmallIcon(R.mipmap.ic_launcher)
                .setContentTitle("وصلت عملية جديدة ومستنية تأكيدك")
                .setContentText(body)
                .setStyle(NotificationCompat.BigTextStyle().bigText(body))
                .setContentIntent(pendingIntent)
                .setAutoCancel(true)
                .build()
            manager.notify(CAPTURE_NOTIFICATION_ID, notification)
        } catch (_: Exception) {
            // التنبيه المحلي اختياري — الالتقاط نفسه أهم
        }
    }

    companion object {
        private const val CAPTURE_CHANNEL_ID = "mizan_imported_payments"
        private const val CAPTURE_NOTIFICATION_ID = 7301

        /**
         * حزمة التطبيق ← اسم المزود المرسل للباك إند.
         * ⚠️ لازم التحقق من كل اسم حزمة على جهاز حقيقي قبل الإطلاق،
         * وحذف/تعديل أي اسم غير مؤكد. تطبيقات الرسائل (SMS) مش
         * موجودة عمداً: قراءة رسايل SMS صلاحية أخطر وسياسة Play
         * أشد، وفودافون كاش لو بيبعت SMS بس مش هيتلقط من هنا.
         */
        private val PROVIDER_BY_PACKAGE: Map<String, String> = mapOf(
            // فودافون مصر (Ana Vodafone — فودافون كاش جواه)
            "com.emeint.android.myservices" to "VodafoneCash",
            // إنستاباي
            "com.egyptianbanks.instapay" to "InstaPay",
            // أورانج كاش / My Orange
            "com.orange.eg" to "OrangeCash",
            // اتصالات كاش / e& money
            "com.etisalat.eg" to "EtisalatCash",
            // بنوك مصرية شائعة (تسمية موحدة Bank لحد ما الباك إند يفرّق)
            "com.cibeg.cibmobile" to "Bank",
            "com.nbe.nbeMobile" to "Bank",
            "com.banquemisr.mobilebanking" to "Bank",
            "com.qnbalahli.mobile" to "Bank",
            "com.alexbank.mobile" to "Bank",
            "com.hsbc.hsbcegypt" to "Bank",
            "com.adib.mobile" to "Bank",
            "com.faisalbank.mobile" to "Bank",
            // فوري
            "com.fawry.fawrymobile" to "Fawry"
        )
    }
}
