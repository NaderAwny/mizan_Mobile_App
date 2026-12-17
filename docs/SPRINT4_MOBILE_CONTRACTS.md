# Sprint 4 Mobile — عقود API المفترضة وخطوات التحقق

قرار المنتج: الإرسال اليدوي المجاني هو الافتراضي. الأوتوماتيك الرسمي
اختياري ومقفل في الواجهة لحد ما الباك إند يفعّله فعلياً؛ اختيار
"تلقائي" في التطبيق تفضيل محلي بس وما بيفعّلش أي إرسال من السيرفر.

## العقود اللي الموبايل مبني عليها

### موافقة واتساب لكل عميل
`PATCH /api/contacts/{id}/whatsapp-opt-in` — body: `{"optIn": true|false}`
الاستجابة: نفس `ContactResponse` الحالي، مع حقول إضافية في `data`:
`whatsAppOptIn` (bool)، `whatsAppOptInAt` (ISO-8601 أو null).
نفس الحقلين متوقعين في `GET /api/contacts/{id}` وفي بروفايل العميل
`GET /api/contacts/{id}/transactions` (الموبايل بيجمع من الاتنين لو واحد ناقص).

### إعدادات التذكيرات
`GET /api/reminders/settings` — `data`:
```json
{
  "mode": "manual",
  "autoSendEnabled": false,
  "whatsAppApiConfigured": false,
  "requiresOptIn": true
}
```
التلقائي يظهر متاح بس لو `whatsAppApiConfigured && autoSendEnabled`.
الموبايل بيقبل أسماء بديلة مؤقتاً (`sendMode`, `automaticEnabled`,
`isWhatsAppApiConfigured`, `serverConfigured`) لحد ما العقد يثبت.
لو الـ endpoint مش موجود أو فشل، الواجهة تعرض اليدوي المجاني وتوضح
إن حالة التفعيل مش مؤكدة من السيرفر.

### تقرير النتيجة الشهري
`GET /api/reports/results/monthly?year=2026&month=12` — `data`:
```json
{
  "year": 2026,
  "month": 12,
  "remindersSent": 42,
  "installmentsPaidAfterReminder": 10,
  "collectedAfterReminder": 18300,
  "overdueCount": 5,
  "overdueAmount": 2500,
  "suggestedFee": 549
}
```
`suggestedFee` اختياري (بيتعرض بس لو رجع). الموبايل بيقبل كمان
`proposedFee` / `estimatedFee` كأسماء بديلة مؤقتة.

### تنبيهات الشذوذ
بتيجي كإشعارات عادية من `GET /api/notifications` بأنواع فيها
`anomaly` أو `insight` أو `alert` (زي `AnomalyAlert`)، والموبايل
بيميّزها بأيقونة تحذير وشارة "تنبيه ميزان" من غير شاشة جديدة.

## خطوات التحقق (مفيش Flutter SDK في بيئة التنفيذ)
1. `flutter pub get`
2. `dart run build_runner build --delete-conflicting-outputs`
   (يولّد freezed/json/retrofit/injectable، ومنها `di.config.dart`؛
   بعد التوليد التسجيل اليدوي المحروس في `lib/app/di/di.dart` يبقى
   زائد عن الحاجة ويتشال في مراجعة منفصلة.)
3. `flutter analyze`
4. `flutter test test/reminders_repository_test.dart test/reminder_settings_monthly_test.dart`
5. تجربة يدوية: بروفايل عميل ← تبديل موافقة واتساب؛
   تذكيرات النهاردة ← أيقونة الإعدادات؛ التقارير ← كارت النتيجة الشهرية
   وتغيير الشهر.
