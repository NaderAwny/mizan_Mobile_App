# Mizan audit

Total: 580

## Summary

- `HARDCODED_STRING`: 181
- `VIEW_LOGIC:async/await`: 91
- `VIEW_LOGIC:helper-method`: 90
- `VIEW_LOGIC:data-transform`: 76
- `VIEW_LOGIC:DateTime.now`: 49
- `VIEW_LOGIC:getIt`: 31
- `LONG_VIEW_FILE`: 16
- `CUBIT_MUTABLE_FIELD`: 13
- `VIEW_LOGIC:switch`: 13
- `CUBIT_EMIT_AFTER_AWAIT`: 12
- `MAGIC_NUMBER`: 7
- `CUBIT_NO_CANCEL`: 1

### lib/app/services/domain_text_normalizer.dart (79)
- L6 `[HARDCODED_STRING]` ٠
- L7 `[HARDCODED_STRING]` ١
- L8 `[HARDCODED_STRING]` ٢
- L9 `[HARDCODED_STRING]` ٣
- L10 `[HARDCODED_STRING]` ٤
- L11 `[HARDCODED_STRING]` ٥
- L12 `[HARDCODED_STRING]` ٦
- L13 `[HARDCODED_STRING]` ٧
- L14 `[HARDCODED_STRING]` ٨
- L15 `[HARDCODED_STRING]` ٩
- L20 `[HARDCODED_STRING]` مليون
- L21 `[HARDCODED_STRING]` ألفين ومية
- L22 `[HARDCODED_STRING]` الفين ومية
- L23 `[HARDCODED_STRING]` ألفين وخمسمية
- L24 `[HARDCODED_STRING]` الفين وخمسمية
- L25 `[HARDCODED_STRING]` ألفين
- L26 `[HARDCODED_STRING]` الفين
- L27 `[HARDCODED_STRING]` ألف ومية
- L28 `[HARDCODED_STRING]` الف ومية
- L29 `[HARDCODED_STRING]` ألف وخمسمية
- L30 `[HARDCODED_STRING]` الف وخمسمية
- L31 `[HARDCODED_STRING]` ثلاثة آلاف
- L32 `[HARDCODED_STRING]` تلات آلاف
- L33 `[HARDCODED_STRING]` تلت تلاف
- L34 `[HARDCODED_STRING]` أربعة آلاف
- L35 `[HARDCODED_STRING]` اربعة الاف
- L36 `[HARDCODED_STRING]` خمسة آلاف
- L37 `[HARDCODED_STRING]` خمس تلاف
- L38 `[HARDCODED_STRING]` عشرة آلاف
- L39 `[HARDCODED_STRING]` عشر تلاف
- L40 `[HARDCODED_STRING]` ألف
- L41 `[HARDCODED_STRING]` الف
- L42 `[HARDCODED_STRING]` تسعمية
- L43 `[HARDCODED_STRING]` تمنمية
- L44 `[HARDCODED_STRING]` سبعمية
- L45 `[HARDCODED_STRING]` ستمية
- L46 `[HARDCODED_STRING]` خمسمية
- L47 `[HARDCODED_STRING]` أربعمية
- L48 `[HARDCODED_STRING]` اربعمية
- L49 `[HARDCODED_STRING]` تلتمية
- L50 `[HARDCODED_STRING]` تلتماية
- L51 `[HARDCODED_STRING]` ميتين
- L52 `[HARDCODED_STRING]` متين
- L53 `[HARDCODED_STRING]` مائتين
- L54 `[HARDCODED_STRING]` مية
- L55 `[HARDCODED_STRING]` ميه
- L56 `[HARDCODED_STRING]` مائة
- L61 `[HARDCODED_STRING]` اجل
- L61 `[HARDCODED_STRING]` آجل
- L62 `[HARDCODED_STRING]` اجلا
- L62 `[HARDCODED_STRING]` آجل
- L63 `[HARDCODED_STRING]` نقدا
- L63 `[HARDCODED_STRING]` نقدي
- L64 `[HARDCODED_STRING]` نقدى
- L64 `[HARDCODED_STRING]` نقدي
- L65 `[HARDCODED_STRING]` اقساط
- L65 `[HARDCODED_STRING]` أقساط
- L66 `[HARDCODED_STRING]` فواتير
- L66 `[HARDCODED_STRING]` فاتورة
- L67 `[HARDCODED_STRING]` مبيعاته
- L67 `[HARDCODED_STRING]` مبيعات
- L68 `[HARDCODED_STRING]` مشترياته
- L68 `[HARDCODED_STRING]` مشتريات
- L69 `[HARDCODED_STRING]` متاخرات
- L69 `[HARDCODED_STRING]` متأخرات
- L177 `[HARDCODED_STRING]` بيع
- L178 `[HARDCODED_STRING]` شراء
- L179 `[HARDCODED_STRING]` اشتريت
- L180 `[HARDCODED_STRING]` تحصيل
- L181 `[HARDCODED_STRING]` حصلت
- L182 `[HARDCODED_STRING]` استلمت
- L183 `[HARDCODED_STRING]` دفع
- L184 `[HARDCODED_STRING]` دفعت
- L185 `[HARDCODED_STRING]` سددت
- L186 `[HARDCODED_STRING]` سجل بيع
- L187 `[HARDCODED_STRING]` سجل شراء
- L188 `[HARDCODED_STRING]` احذف
- L189 `[HARDCODED_STRING]` حذف
- L190 `[HARDCODED_STRING]` قسط

### lib/data/network/error_handler.dart (44)
- L149 `[HARDCODED_STRING]` not valid
- L150 `[HARDCODED_STRING]` must be a valid
- L151 `[HARDCODED_STRING]` البريد الإلكتروني المدخل غير صالح، يرجى التأكد من 
- L156 `[HARDCODED_STRING]` already registered
- L157 `[HARDCODED_STRING]` already been taken
- L158 `[HARDCODED_STRING]` البريد الإلكتروني مسجل مسبقاً، يرجى تسجيل الدخول أ
- L160 `[HARDCODED_STRING]` user not found
- L161 `[HARDCODED_STRING]` account not found
- L162 `[HARDCODED_STRING]` not found
- L163 `[HARDCODED_STRING]` البريد الإلكتروني غير مسجل، يرجى إنشاء حساب جديد أ
- L167 `[HARDCODED_STRING]` invalid otp
- L168 `[HARDCODED_STRING]` otp is invalid
- L169 `[HARDCODED_STRING]` invalid code
- L170 `[HARDCODED_STRING]` wrong code
- L171 `[HARDCODED_STRING]` code is invalid
- L172 `[HARDCODED_STRING]` رمز التحقق غير صحيح، يرجى التأكد من الأرقام وإعادة
- L176 `[HARDCODED_STRING]` انتهت صلاحية رمز التحقق، يرجى طلب إرسال رمز جديد.
- L180 `[HARDCODED_STRING]` too many requests
- L180 `[HARDCODED_STRING]` rate limit
- L181 `[HARDCODED_STRING]` تم تجاوز عدد المحاولات المسموح بها، يرجى الانتظار 
- L186 `[HARDCODED_STRING]` token expired
- L188 `[HARDCODED_STRING]` انتهت صلاحية الجلسة، يرجى تسجيل الدخول مجدداً.
- L194 `[HARDCODED_STRING]` connection refused
- L195 `[HARDCODED_STRING]` تعذر الاتصال بالخادم، يرجى التحقق من اتصالك بالإنت
- L207 `[HARDCODED_STRING]` البيانات المدخلة غير صحيحة، يرجى مراجعة المدخلات و
- L212 `[HARDCODED_STRING]` غير مصرح بالدخول، يرجى التحقق من بياناتك أو إعادة 
- L215 `[HARDCODED_STRING]` ليس لديك الصلاحية لتنفيذ هذا الإجراء.
- L219 `[HARDCODED_STRING]` الحساب أو العنصر المطلوب غير موجود في النظام.
- L224 `[HARDCODED_STRING]` البيانات المدخلة (كالبريد الإلكتروني) مسجلة مسبقاً
- L229 `[HARDCODED_STRING]` البيانات المدخلة غير صالحة، يرجى التأكد من صحة الب
- L234 `[HARDCODED_STRING]` تم تجاوز عدد المحاولات المسموح بها، يرجى الانتظار 
- L239 `[HARDCODED_STRING]` حدث خطأ غير متوقع في خادم النظام، يرجى المحاولة بع
- L246 `[HARDCODED_STRING]` الخدمة غير متوفرة مؤقتاً بسبب أعمال الصيانة، يرجى 
- L343 `[HARDCODED_STRING]` البيانات المدخلة غير صحيحة، يرجى مراجعة الحقول وال
- L344 `[HARDCODED_STRING]` غير مصرح بالدخول، يرجى تسجيل الدخول مجدداً.
- L345 `[HARDCODED_STRING]` ليس لديك الصلاحية لتنفيذ هذا الإجراء.
- L347 `[HARDCODED_STRING]` حدث خطأ في خادم النظام، يرجى المحاولة لاحقاً.
- L348 `[HARDCODED_STRING]` الحساب أو العنصر المطلوب غير موجود.
- L350 `[HARDCODED_STRING]` انتهت مهلة الاتصال بالخادم، يرجى التأكد من اتصال ا
- L351 `[HARDCODED_STRING]` تم إلغاء العملية.
- L353 `[HARDCODED_STRING]` استغرق الخادم وقتاً أطول للاستجابة، يرجى إعادة الم
- L355 `[HARDCODED_STRING]` انتهت مهلة إرسال البيانات، يرجى إعادة المحاولة.
- L358 `[HARDCODED_STRING]` لا يوجد اتصال بالإنترنت، يرجى التحقق من الشبكة.
- L360 `[HARDCODED_STRING]` حدث خطأ غير متوقع، يرجى التحقق من البيانات والمحاو

### lib/app/utils/date_utils.dart (29)
- L96 `[HARDCODED_STRING]` dd-MM-yyyy hh:mm a
- L99 `[HARDCODED_STRING]` ص
- L99 `[HARDCODED_STRING]` م
- L115 `[HARDCODED_STRING]` م
- L115 `[HARDCODED_STRING]` ص
- L126 `[HARDCODED_STRING]` الآن
- L131 `[HARDCODED_STRING]` منذ دقيقة
- L132 `[HARDCODED_STRING]` منذ دقيقتين
- L133 `[HARDCODED_STRING]` منذ $m دقائق
- L134 `[HARDCODED_STRING]` منذ $m دقيقة
- L142 `[HARDCODED_STRING]` منذ ساعة
- L143 `[HARDCODED_STRING]` منذ ساعتين
- L144 `[HARDCODED_STRING]` منذ $h ساعات
- L145 `[HARDCODED_STRING]` منذ $h ساعة
- L150 `[HARDCODED_STRING]` أمس ${formatTimeAr(date)}
- L152 `[HARDCODED_STRING]` منذ يومين
- L154 `[HARDCODED_STRING]` منذ $daysDiff أيام
- L166 `[HARDCODED_STRING]` كاش
- L167 `[HARDCODED_STRING]` نقدي
- L170 `[HARDCODED_STRING]` آجل
- L171 `[HARDCODED_STRING]` اجل
- L172 `[HARDCODED_STRING]` آجل
- L175 `[HARDCODED_STRING]` تقسيط
- L176 `[HARDCODED_STRING]` قسط
- L177 `[HARDCODED_STRING]` أقساط
- L179 `[HARDCODED_STRING]` جزئي
- L180 `[HARDCODED_STRING]` جزئي
- L183 `[HARDCODED_STRING]` تحويل بنكي
- L186 `[HARDCODED_STRING]` شيك

### lib/presentation/voice_note/get_voice_note_cubit/get_voice_note_view.dart (29)
- L1 `[LONG_VIEW_FILE]` 1401 سطر -> قسّمه widgets
- L45 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L48 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L141 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L145 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L154 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L173 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L178 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L194 `[VIEW_LOGIC:helper-method]` List<VoiceNoteModel> _filterItems( -> move to cubit/state getter/mapper
- L200 `[VIEW_LOGIC:data-transform]` .where( -> move to cubit/state
- L219 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L220 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L229 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L230 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L239 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L242 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L246 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L247 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L269 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L351 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L352 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L601 `[HARDCODED_STRING]` $count ملاحظة
- L965 `[VIEW_LOGIC:helper-method]` String _formatRemaining( -> move to cubit/state getter/mapper
- L974 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L978 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L983 `[VIEW_LOGIC:switch]` switch ( -> move to cubit/state
- L1026 `[VIEW_LOGIC:helper-method]` DateTime _parseToLocal( -> move to cubit/state getter/mapper
- L1028 `[VIEW_LOGIC:helper-method]` String _formatDate( -> move to cubit/state getter/mapper
- L1394 `[VIEW_LOGIC:helper-method]` bool shouldRepaint( -> move to cubit/state getter/mapper

### lib/presentation/operations/quick_purchase_view.dart (28)
- L1 `[LONG_VIEW_FILE]` 1623 سطر -> قسّمه widgets
- L35 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L56 `[VIEW_LOGIC:data-transform]` .toStringAsFixed( -> move to cubit/state
- L76 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L84 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L107 `[VIEW_LOGIC:data-transform]` double.tryParse( -> move to cubit/state
- L117 `[VIEW_LOGIC:data-transform]` double.tryParse( -> move to cubit/state
- L122 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L126 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L173 `[VIEW_LOGIC:data-transform]` .toStringAsFixed( -> move to cubit/state
- L181 `[VIEW_LOGIC:data-transform]` double.tryParse( -> move to cubit/state
- L186 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L187 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L210 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L211 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L214 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L234 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L237 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L254 `[VIEW_LOGIC:data-transform]` num.tryParse( -> move to cubit/state
- L264 `[VIEW_LOGIC:data-transform]` num.tryParse( -> move to cubit/state
- L529 `[VIEW_LOGIC:data-transform]` double.tryParse( -> move to cubit/state
- L1088 `[HARDCODED_STRING]` $cnt أقساط
- L1265 `[VIEW_LOGIC:data-transform]` .toStringAsFixed( -> move to cubit/state
- L1300 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L1386 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L1388 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L1391 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L1487 `[HARDCODED_STRING]` مجموع الأقساط: $sum / إجمالي الفاتورة: $totalAmoun

### lib/presentation/operations/quick_sale_view.dart (28)
- L1 `[LONG_VIEW_FILE]` 1619 سطر -> قسّمه widgets
- L35 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L56 `[VIEW_LOGIC:data-transform]` .toStringAsFixed( -> move to cubit/state
- L76 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L84 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L107 `[VIEW_LOGIC:data-transform]` double.tryParse( -> move to cubit/state
- L117 `[VIEW_LOGIC:data-transform]` double.tryParse( -> move to cubit/state
- L122 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L126 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L172 `[VIEW_LOGIC:data-transform]` .toStringAsFixed( -> move to cubit/state
- L180 `[VIEW_LOGIC:data-transform]` double.tryParse( -> move to cubit/state
- L185 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L186 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L209 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L210 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L213 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L233 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L236 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L253 `[VIEW_LOGIC:data-transform]` num.tryParse( -> move to cubit/state
- L263 `[VIEW_LOGIC:data-transform]` num.tryParse( -> move to cubit/state
- L527 `[VIEW_LOGIC:data-transform]` double.tryParse( -> move to cubit/state
- L1092 `[HARDCODED_STRING]` $cnt أقساط
- L1270 `[VIEW_LOGIC:data-transform]` .toStringAsFixed( -> move to cubit/state
- L1305 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L1387 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L1389 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L1392 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L1489 `[HARDCODED_STRING]` مجموع الأقساط: $sum / إجمالي الفاتورة: $totalAmoun

### lib/presentation/voice_note/create_voice_note_cubit/create_voice_note_view.dart (28)
- L1 `[LONG_VIEW_FILE]` 1466 سطر -> قسّمه widgets
- L38 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L130 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L132 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L133 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L135 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L137 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L164 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L169 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L181 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L185 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L189 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L196 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L201 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L209 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L216 `[VIEW_LOGIC:helper-method]` String _formatDuration( -> move to cubit/state getter/mapper
- L217 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L218 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L223 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L225 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L241 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L243 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L245 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L247 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L289 `[VIEW_LOGIC:data-transform]` num.tryParse( -> move to cubit/state
- L332 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L1108 `[VIEW_LOGIC:data-transform]` num.tryParse( -> move to cubit/state
- L1298 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state

### lib/presentation/statistics/statistics_view.dart (23)
- L26 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L29 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L42 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L45 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L52 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L56 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L83 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L86 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L87 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L90 `[VIEW_LOGIC:data-transform]` .split( -> move to cubit/state
- L92 `[VIEW_LOGIC:data-transform]` int.tryParse( -> move to cubit/state
- L93 `[VIEW_LOGIC:data-transform]` int.tryParse( -> move to cubit/state
- L97 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L108 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L127 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L132 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L135 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L138 `[VIEW_LOGIC:data-transform]` .split( -> move to cubit/state
- L140 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L142 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L143 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L149 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L150 `[VIEW_LOGIC:async/await]` await -> move to cubit/state

### lib/presentation/voice_note/get_voice_note_by_id_cubit/get_voice_note_by_id_view.dart (19)
- L1 `[LONG_VIEW_FILE]` 1027 سطر -> قسّمه widgets
- L36 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L103 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L105 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L117 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L119 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L124 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L141 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L146 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L149 `[VIEW_LOGIC:helper-method]` double _getPlaybackPosition( -> move to cubit/state getter/mapper
- L155 `[VIEW_LOGIC:helper-method]` String _formatDuration( -> move to cubit/state getter/mapper
- L159 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L163 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L167 `[VIEW_LOGIC:helper-method]` DateTime _parseToLocal( -> move to cubit/state getter/mapper
- L169 `[VIEW_LOGIC:helper-method]` String _formatDate( -> move to cubit/state getter/mapper
- L179 `[VIEW_LOGIC:helper-method]` String _formatDateTime( -> move to cubit/state getter/mapper
- L198 `[VIEW_LOGIC:switch]` switch ( -> move to cubit/state
- L457 `[VIEW_LOGIC:data-transform]` .substring( -> move to cubit/state
- L697 `[VIEW_LOGIC:switch]` switch ( -> move to cubit/state

### lib/presentation/common/state_renderer/state_renderer_impl.dart (15)
- L14 `[VIEW_LOGIC:helper-method]` String getMessage( -> move to cubit/state getter/mapper
- L31 `[VIEW_LOGIC:helper-method]` String getMessage( -> move to cubit/state getter/mapper
- L33 `[VIEW_LOGIC:helper-method]` String getTitle( -> move to cubit/state getter/mapper
- L48 `[VIEW_LOGIC:helper-method]` int get hashCode => -> move to cubit/state getter/mapper
- L62 `[VIEW_LOGIC:helper-method]` String getMessage( -> move to cubit/state getter/mapper
- L64 `[VIEW_LOGIC:helper-method]` String getTitle( -> move to cubit/state getter/mapper
- L79 `[VIEW_LOGIC:helper-method]` int get hashCode => -> move to cubit/state getter/mapper
- L93 `[VIEW_LOGIC:helper-method]` String getMessage( -> move to cubit/state getter/mapper
- L95 `[VIEW_LOGIC:helper-method]` String getTitle( -> move to cubit/state getter/mapper
- L110 `[VIEW_LOGIC:helper-method]` int get hashCode => -> move to cubit/state getter/mapper
- L120 `[VIEW_LOGIC:helper-method]` String getMessage( -> move to cubit/state getter/mapper
- L132 `[VIEW_LOGIC:helper-method]` int get hashCode => -> move to cubit/state getter/mapper
- L143 `[VIEW_LOGIC:helper-method]` String getMessage( -> move to cubit/state getter/mapper
- L157 `[VIEW_LOGIC:helper-method]` int get hashCode => -> move to cubit/state getter/mapper
- L170 `[VIEW_LOGIC:switch]` switch ( -> move to cubit/state

### lib/presentation/transactions/get_transaction_by_id/transaction_by_id_view.dart (15)
- L1 `[LONG_VIEW_FILE]` 1246 سطر -> قسّمه widgets
- L39 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L674 `[HARDCODED_STRING]` قسط $installmentNumber
- L853 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L1145 `[VIEW_LOGIC:helper-method]` String _getBadgeText( -> move to cubit/state getter/mapper
- L1155 `[VIEW_LOGIC:helper-method]` String _getAmountSubtitle( -> move to cubit/state getter/mapper
- L1164 `[VIEW_LOGIC:helper-method]` String _getPartyLabel( -> move to cubit/state getter/mapper
- L1170 `[VIEW_LOGIC:helper-method]` String _getTransactionTypeLabel( -> move to cubit/state getter/mapper
- L1180 `[VIEW_LOGIC:helper-method]` String _getPaymentMethodLabel( -> move to cubit/state getter/mapper
- L1190 `[VIEW_LOGIC:helper-method]` String _getInstallmentPlanModeLabel( -> move to cubit/state getter/mapper
- L1198 `[VIEW_LOGIC:helper-method]` String _formatAmount( -> move to cubit/state getter/mapper
- L1219 `[VIEW_LOGIC:helper-method]` DateTime _parseToLocal( -> move to cubit/state getter/mapper
- L1221 `[VIEW_LOGIC:helper-method]` String _formatDate( -> move to cubit/state getter/mapper
- L1232 `[VIEW_LOGIC:helper-method]` String _formatDateTime( -> move to cubit/state getter/mapper
- L1238 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state

### lib/presentation/transactions/pay_installment/widgets/pay_installment_sheet.dart (15)
- L42 `[VIEW_LOGIC:helper-method]` String _formatAmount( -> move to cubit/state getter/mapper
- L63 `[VIEW_LOGIC:helper-method]` String _formatDateTime( -> move to cubit/state getter/mapper
- L66 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L71 `[VIEW_LOGIC:helper-method]` String _formatDueDate( -> move to cubit/state getter/mapper
- L83 `[VIEW_LOGIC:helper-method]` int _overdueDays( -> move to cubit/state getter/mapper
- L89 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L101 `[VIEW_LOGIC:helper-method]` String _overdueLabel( -> move to cubit/state getter/mapper
- L105 `[HARDCODED_STRING]` أيام
- L105 `[HARDCODED_STRING]` مستحق خلال $remaining ${remaining == 1 ? AppString
- L109 `[HARDCODED_STRING]` أيام
- L109 `[HARDCODED_STRING]` متأخر $days ${days == 1 ? AppStrings.dayUnit : 'أي
- L113 `[VIEW_LOGIC:helper-method]` Color _overdueColor( -> move to cubit/state getter/mapper
- L119 `[VIEW_LOGIC:helper-method]` Color _overdueContainerColor( -> move to cubit/state getter/mapper
- L125 `[VIEW_LOGIC:helper-method]` String _getPartyLabel( -> move to cubit/state getter/mapper
- L457 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state

### lib/presentation/home/services/insights_service.dart (10)
- L25 `[VIEW_LOGIC:helper-method]` int get hashCode => -> move to cubit/state getter/mapper
- L35 `[VIEW_LOGIC:helper-method]` List<InsightItem> generateInsights( -> move to cubit/state getter/mapper
- L44 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L63 `[VIEW_LOGIC:data-transform]` DateTime.tryParse( -> move to cubit/state
- L93 `[HARDCODED_STRING]` 💰 صافي النهارده $formattedNet ج.م
- L111 `[HARDCODED_STRING]` 🏆 أكتر عميل عندك: $topCustomer
- L147 `[HARDCODED_STRING]` ⚡ سجّلت $opCount معاملة مالية هذا الشهر
- L157 `[VIEW_LOGIC:helper-method]` List<double> calculateDailyCumulativeNet( -> move to cubit/state getter/mapper
- L162 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L179 `[VIEW_LOGIC:data-transform]` DateTime.tryParse( -> move to cubit/state

### lib/presentation/assistant/view/widgets/assistant_message_sections.dart (8)
- L77 `[VIEW_LOGIC:helper-method]` String _formatDate( -> move to cubit/state getter/mapper
- L79 `[VIEW_LOGIC:data-transform]` DateTime.parse( -> move to cubit/state
- L82 `[VIEW_LOGIC:data-transform]` .split( -> move to cubit/state
- L156 `[HARDCODED_STRING]` $amount ج.م
- L353 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L356 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L400 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L400 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state

### lib/presentation/customers/contact_profile_view.dart (8)
- L1 `[LONG_VIEW_FILE]` 349 سطر -> قسّمه widgets
- L33 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L44 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L55 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L160 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L162 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L210 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L212 `[VIEW_LOGIC:async/await]` await -> move to cubit/state

### lib/presentation/installments/widgets/installment_status_style.dart (8)
- L110 `[VIEW_LOGIC:helper-method]` static String getOrdinal( -> move to cubit/state getter/mapper
- L118 `[VIEW_LOGIC:helper-method]` static String formatAmount( -> move to cubit/state getter/mapper
- L125 `[VIEW_LOGIC:helper-method]` static String formatArabicDate( -> move to cubit/state getter/mapper
- L135 `[VIEW_LOGIC:helper-method]` static String formatShortDate( -> move to cubit/state getter/mapper
- L143 `[VIEW_LOGIC:helper-method]` static String getTodayFormatted( -> move to cubit/state getter/mapper
- L144 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L148 `[VIEW_LOGIC:helper-method]` static String getInitials( -> move to cubit/state getter/mapper
- L150 `[VIEW_LOGIC:data-transform]` .split( -> move to cubit/state

### lib/presentation/assistant/assistant_chat_cubit/assistant_chat_cubit.dart (6)
- L52 `[CUBIT_EMIT_AFTER_AWAIT]` ensureSession(): emit بعد await بدون isClosed -> if (isClosed) return;
- L79 `[CUBIT_EMIT_AFTER_AWAIT]` sendText(): emit بعد await بدون isClosed -> if (isClosed) return;
- L150 `[CUBIT_EMIT_AFTER_AWAIT]` retryLast(): emit بعد await بدون isClosed -> if (isClosed) return;
- L310 `[CUBIT_EMIT_AFTER_AWAIT]` confirm(): emit بعد await بدون isClosed -> if (isClosed) return;
- L388 `[CUBIT_EMIT_AFTER_AWAIT]` cancel(): emit بعد await بدون isClosed -> if (isClosed) return;
- L474 `[CUBIT_EMIT_AFTER_AWAIT]` endSession(): emit بعد await بدون isClosed -> if (isClosed) return;

### lib/presentation/assistant/ux/comparison_fetcher.dart (6)
- L32 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L35 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L46 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L47 `[VIEW_LOGIC:data-transform]` .fold( -> move to cubit/state
- L58 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L64 `[VIEW_LOGIC:data-transform]` .fold( -> move to cubit/state

### lib/presentation/customers/widgets/contact_transaction_tile.dart (6)
- L23 `[VIEW_LOGIC:helper-method]` bool get _isSale => -> move to cubit/state getter/mapper
- L28 `[VIEW_LOGIC:helper-method]` String _formatDate( -> move to cubit/state getter/mapper
- L32 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L32 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L32 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L32 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state

### lib/presentation/home/widgets/recent_transactions_empty_state.dart (6)
- L23 `[MAGIC_NUMBER]` 16.w
- L23 `[MAGIC_NUMBER]` 20.h
- L33 `[MAGIC_NUMBER]` 70.r
- L34 `[MAGIC_NUMBER]` 70.r
- L36 `[MAGIC_NUMBER]` 12.h
- L45 `[MAGIC_NUMBER]` 4.h

### lib/presentation/home/widgets/transaction_item_tile.dart (6)
- L32 `[VIEW_LOGIC:helper-method]` String _getSubtitle( -> move to cubit/state getter/mapper
- L50 `[VIEW_LOGIC:helper-method]` String _formatDate( -> move to cubit/state getter/mapper
- L54 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L63 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L68 `[HARDCODED_STRING]` اليوم، $timeStr
- L70 `[HARDCODED_STRING]` أمس، $timeStr

### lib/presentation/statistics/widgets/statistics_sections.dart (6)
- L37 `[VIEW_LOGIC:helper-method]` static String formatMonthYearDisplay( -> move to cubit/state getter/mapper
- L38 `[VIEW_LOGIC:data-transform]` .split( -> move to cubit/state
- L41 `[VIEW_LOGIC:data-transform]` int.tryParse( -> move to cubit/state
- L44 `[HARDCODED_STRING]` $monthName $year (شهر $monthInt)
- L318 `[HARDCODED_STRING]` بيانات يوم: $date
- L564 `[HARDCODED_STRING]` $operationsCount عملية

### lib/presentation/assistant/assistant_voice_cubit/assistant_voice_cubit.dart (5)
- L1 `[CUBIT_NO_CANCEL]` Timer/Subscription بدون cancel في close()
- L20 `[CUBIT_MUTABLE_FIELD]` Duration autoSendDuration; -> move into State
- L21 `[CUBIT_MUTABLE_FIELD]` bool autoSendEnabled; -> move into State
- L49 `[CUBIT_MUTABLE_FIELD]` Future<void> preWarm() async {
    final Future<void>? audioFuture = _audioService?.preload(); -> move into State
- L289 `[CUBIT_EMIT_AFTER_AWAIT]` _ensurePermission(): emit بعد await بدون isClosed -> if (isClosed) return;

### lib/presentation/assistant/ux/orb_reactive.dart (5)
- L49 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L82 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L107 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L109 `[VIEW_LOGIC:switch]` switch ( -> move to cubit/state
- L256 `[VIEW_LOGIC:helper-method]` bool shouldRepaint( -> move to cubit/state getter/mapper

### lib/presentation/customers/customers_view.dart (5)
- L31 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L241 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L242 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L261 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L262 `[VIEW_LOGIC:async/await]` await -> move to cubit/state

### lib/presentation/customers/widgets/vip_contact_card.dart (5)
- L27 `[VIEW_LOGIC:helper-method]` String _getInitials( -> move to cubit/state getter/mapper
- L28 `[VIEW_LOGIC:data-transform]` .split( -> move to cubit/state
- L30 `[VIEW_LOGIC:data-transform]` .substring( -> move to cubit/state
- L31 `[VIEW_LOGIC:data-transform]` .substring( -> move to cubit/state
- L31 `[VIEW_LOGIC:data-transform]` .substring( -> move to cubit/state

### lib/presentation/home/home_view.dart (5)
- L61 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L65 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L85 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L91 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L96 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state

### lib/presentation/home/widgets/hero_balance_card.dart (5)
- L181 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L186 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L213 `[VIEW_LOGIC:helper-method]` String _formatAmount( -> move to cubit/state getter/mapper
- L216 `[VIEW_LOGIC:data-transform]` .toStringAsFixed( -> move to cubit/state
- L216 `[VIEW_LOGIC:data-transform]` .split( -> move to cubit/state

### lib/presentation/register/register_view.dart (5)
- L1 `[LONG_VIEW_FILE]` 363 سطر -> قسّمه widgets
- L33 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L335 `[VIEW_LOGIC:helper-method]` String? _firstNameHint( -> move to cubit/state getter/mapper
- L345 `[VIEW_LOGIC:helper-method]` String? _lastNameHint( -> move to cubit/state getter/mapper
- L355 `[VIEW_LOGIC:helper-method]` String? _emailHint( -> move to cubit/state getter/mapper

### lib/presentation/transactions/widgets/transaction_card_item.dart (5)
- L33 `[VIEW_LOGIC:helper-method]` String _formatTime( -> move to cubit/state getter/mapper
- L42 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L50 `[VIEW_LOGIC:helper-method]` String _getTitle( -> move to cubit/state getter/mapper
- L99 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L100 `[VIEW_LOGIC:async/await]` await -> move to cubit/state

### lib/app/services/notification_service.dart (4)
- L29 `[HARDCODED_STRING]` تنبيه ميزان
- L119 `[HARDCODED_STRING]` Mizan Reminders
- L120 `[HARDCODED_STRING]` تذكيرات ومواعيد استحقاق ميزان
- L239 `[HARDCODED_STRING]` تنبيه ميزان

### lib/presentation/assistant/view/assistant_chat_view.dart (4)
- L1 `[LONG_VIEW_FILE]` 319 سطر -> قسّمه widgets
- L30 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L33 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L137 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state

### lib/presentation/auth_verification/auth_verification.dart (4)
- L1 `[LONG_VIEW_FILE]` 836 سطر -> قسّمه widgets
- L43 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L219 `[VIEW_LOGIC:data-transform]` .replaceAll( -> move to cubit/state
- L220 `[VIEW_LOGIC:data-transform]` .split( -> move to cubit/state

### lib/presentation/customers/contact_form_view.dart (4)
- L1 `[LONG_VIEW_FILE]` 439 سطر -> قسّمه widgets
- L27 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L57 `[VIEW_LOGIC:data-transform]` .replaceAll( -> move to cubit/state
- L58 `[VIEW_LOGIC:data-transform]` .replaceAll( -> move to cubit/state

### lib/presentation/customers/widgets/contact_card.dart (4)
- L27 `[VIEW_LOGIC:helper-method]` Color _getAvatarBg( -> move to cubit/state getter/mapper
- L40 `[VIEW_LOGIC:helper-method]` Color _getAvatarTextColor( -> move to cubit/state getter/mapper
- L53 `[VIEW_LOGIC:helper-method]` String _getInitialLetter( -> move to cubit/state getter/mapper
- L56 `[VIEW_LOGIC:data-transform]` .substring( -> move to cubit/state

### lib/presentation/select_user_type/select_user_type_view.dart (4)
- L1 `[LONG_VIEW_FILE]` 660 سطر -> قسّمه widgets
- L30 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L89 `[VIEW_LOGIC:helper-method]` bool _isShopNameValid( -> move to cubit/state getter/mapper
- L95 `[VIEW_LOGIC:helper-method]` bool _canProceed( -> move to cubit/state getter/mapper

### lib/presentation/assistant/view/widgets/assistant_message_card.dart (3)
- L197 `[VIEW_LOGIC:helper-method]` bool _hasMetric( -> move to cubit/state getter/mapper
- L204 `[VIEW_LOGIC:helper-method]` bool _hasPayloadItems( -> move to cubit/state getter/mapper
- L212 `[VIEW_LOGIC:helper-method]` List<dynamic> _extractItems( -> move to cubit/state getter/mapper

### lib/presentation/assistant/view/widgets/metric_summary_card.dart (3)
- L59 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L64 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L74 `[VIEW_LOGIC:async/await]` await -> move to cubit/state

### lib/presentation/assistant/view/widgets/thinking_counter_widget.dart (3)
- L48 `[VIEW_LOGIC:helper-method]` String _formatSeconds( -> move to cubit/state getter/mapper
- L51 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L51 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state

### lib/presentation/customers/contacts_cubit/contacts_cubit.dart (3)
- L31 `[CUBIT_MUTABLE_FIELD]` int currentPage = 1; -> move into State
- L35 `[CUBIT_MUTABLE_FIELD]` List<Object> _buildFlatRows(List<Contact> contacts) {
    final Map<String, List<Contact>> map = <String, List<Contact>>{}; -> move into State
- L173 `[CUBIT_MUTABLE_FIELD]` Future<void> toggleVip(String contactId) async {
    final List<Contact>? currentList = state.data; -> move into State

### lib/presentation/home/widgets/center_assistant_orb_item.dart (3)
- L54 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L56 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L57 `[VIEW_LOGIC:async/await]` await -> move to cubit/state

### lib/presentation/home/widgets/home_dashboard_tab.dart (3)
- L43 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L44 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L45 `[VIEW_LOGIC:async/await]` await -> move to cubit/state

### lib/presentation/home/widgets/nav_bar_item.dart (3)
- L61 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L63 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L64 `[VIEW_LOGIC:async/await]` await -> move to cubit/state

### lib/presentation/home/widgets/sparkline_widget.dart (3)
- L46 `[VIEW_LOGIC:data-transform]` .reduce( -> move to cubit/state
- L47 `[VIEW_LOGIC:data-transform]` .reduce( -> move to cubit/state
- L119 `[VIEW_LOGIC:helper-method]` bool shouldRepaint( -> move to cubit/state getter/mapper

### lib/presentation/notifications/notifications_cubit/notifications_cubit.dart (3)
- L35 `[CUBIT_MUTABLE_FIELD]` List<Object> _buildGroupedRows(List<NotificationModel> items) {
    final Map<String, List<NotificationModel>> grouped =
        <String, List<NotificationModel>>{}; -> move into State
- L205 `[CUBIT_MUTABLE_FIELD]` Future<void> markAsRead(String notificationId) async {
    final List<NotificationModel>? currentList = state.data; -> move into State
- L284 `[CUBIT_MUTABLE_FIELD]` Future<void> markAllAsRead() async {
    final List<NotificationModel>? currentList = state.data; -> move into State

### lib/presentation/notifications/widgets/notification_card.dart (3)
- L20 `[VIEW_LOGIC:async/await]` async -> move to cubit/state
- L24 `[VIEW_LOGIC:async/await]` await -> move to cubit/state
- L31 `[VIEW_LOGIC:async/await]` await -> move to cubit/state

### lib/presentation/notifications/widgets/notification_formatters.dart (3)
- L6 `[VIEW_LOGIC:helper-method]` static String getGroupLabel( -> move to cubit/state getter/mapper
- L15 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state
- L31 `[VIEW_LOGIC:helper-method]` static String formatRelativeTime( -> move to cubit/state getter/mapper

### lib/presentation/send_otp/send_otp_view.dart (3)
- L1 `[LONG_VIEW_FILE]` 436 سطر -> قسّمه widgets
- L43 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L271 `[VIEW_LOGIC:helper-method]` String? _emailHint( -> move to cubit/state getter/mapper

### lib/presentation/send_otp/widgets/countdown_timer_widget.dart (3)
- L40 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L41 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L53 `[HARDCODED_STRING]` إعادة الإرسال خلال $formattedTime

### lib/presentation/send_otp/widgets/send_button.dart (3)
- L75 `[HARDCODED_STRING]` إرسال الرمز (${(seconds ~/ 60).toString().padLeft(
- L75 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L75 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state

### lib/presentation/splash/splash_view.dart (3)
- L1 `[LONG_VIEW_FILE]` 487 سطر -> قسّمه widgets
- L87 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L188 `[VIEW_LOGIC:switch]` switch ( -> move to cubit/state

### lib/presentation/assistant/ux/suggestions.dart (2)
- L50 `[VIEW_LOGIC:switch]` switch ( -> move to cubit/state
- L115 `[VIEW_LOGIC:data-transform]` .where( -> move to cubit/state

### lib/presentation/assistant/view/widgets/assistant_orb.dart (2)
- L83 `[VIEW_LOGIC:switch]` switch ( -> move to cubit/state
- L426 `[VIEW_LOGIC:helper-method]` bool shouldRepaint( -> move to cubit/state getter/mapper

### lib/presentation/customers/widgets/contact_profile_header.dart (2)
- L16 `[VIEW_LOGIC:helper-method]` String _getInitialLetter( -> move to cubit/state getter/mapper
- L19 `[VIEW_LOGIC:data-transform]` .substring( -> move to cubit/state

### lib/presentation/get_profile/get_profile.dart (2)
- L32 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state
- L35 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state

### lib/presentation/get_profile/widgets/profile_content.dart (2)
- L137 `[VIEW_LOGIC:helper-method]` String _mapUserType( -> move to cubit/state getter/mapper
- L138 `[VIEW_LOGIC:switch]` switch ( -> move to cubit/state

### lib/presentation/operations/quick_transaction_args.dart (2)
- L35 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state
- L35 `[VIEW_LOGIC:data-transform]` .padLeft( -> move to cubit/state

### lib/presentation/operations/widgets/contact_picker_bottom_sheet.dart (2)
- L30 `[VIEW_LOGIC:helper-method]` bool get isFromDirectory => -> move to cubit/state getter/mapper
- L98 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state

### lib/presentation/transactions/transactions_view.dart (2)
- L1 `[LONG_VIEW_FILE]` 383 سطر -> قسّمه widgets
- L32 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state

### lib/data/network/auth_interceptor.dart (1)
- L68 `[HARDCODED_STRING]` No refresh token

### lib/data/network/timing_interceptor.dart (1)
- L26 `[HARDCODED_STRING]` 401 (refresh + retry follows)

### lib/presentation/assistant/ux/assistant_ui_signals.dart (1)
- L16 `[VIEW_LOGIC:switch]` switch ( -> move to cubit/state

### lib/presentation/assistant/ux/comparison.dart (1)
- L25 `[VIEW_LOGIC:switch]` switch ( -> move to cubit/state

### lib/presentation/assistant/ux/count_up_number.dart (1)
- L122 `[VIEW_LOGIC:switch]` switch ( -> move to cubit/state

### lib/presentation/assistant/ux/sound_level_normalizer.dart (1)
- L17 `[VIEW_LOGIC:helper-method]` double normalize( -> move to cubit/state getter/mapper

### lib/presentation/assistant/view/widgets/voice_recording_cards.dart (1)
- L271 `[VIEW_LOGIC:data-transform]` .replaceAll( -> move to cubit/state

### lib/presentation/auth_verification/verify_otp_cubit/verify_otp_cubit.dart (1)
- L17 `[CUBIT_EMIT_AFTER_AWAIT]` verify(): emit بعد await بدون isClosed -> if (isClosed) return;

### lib/presentation/common/state_renderer/flow_dialog.dart (1)
- L21 `[VIEW_LOGIC:helper-method]` static bool get isShowing => -> move to cubit/state getter/mapper

### lib/presentation/common/state_renderer/state_renderer.dart (1)
- L42 `[VIEW_LOGIC:switch]` switch ( -> move to cubit/state

### lib/presentation/customers/widgets/delete_contact_bottom_sheet.dart (1)
- L104 `[HARDCODED_STRING]` سيتم حذف \"$contactName\" وجميع بيانات المعاملات و

### lib/presentation/get_profile/widgets/profile_hero_header.dart (1)
- L167 `[VIEW_LOGIC:helper-method]` String _getInitials( -> move to cubit/state getter/mapper

### lib/presentation/home/home_tab_cubit.dart (1)
- L14 `[CUBIT_MUTABLE_FIELD]` bool operator ==(Object other) =>
      other is HomeTabState &&
      other.index == index &&
      other.builtMask == builtMask; -> move into State

### lib/presentation/home/widgets/custom_bottom_nav_bar.dart (1)
- L273 `[VIEW_LOGIC:helper-method]` bool shouldRepaint( -> move to cubit/state getter/mapper

### lib/presentation/home/widgets/drawer_footer.dart (1)
- L23 `[VIEW_LOGIC:DateTime.now]` DateTime.now() -> move to cubit/state

### lib/presentation/home/widgets/mizan_drawer.dart (1)
- L75 `[VIEW_LOGIC:helper-method]` List<_DrawerItemModel> _getDrawerItems( -> move to cubit/state getter/mapper

### lib/presentation/home/widgets/recent_transactions_loading_state.dart (1)
- L23 `[MAGIC_NUMBER]` 24.h

### lib/presentation/installments/installments_history/installments_history_cubit.dart (1)
- L19 `[CUBIT_MUTABLE_FIELD]` int currentPage = 1; -> move into State

### lib/presentation/installments/installments_history/installments_history_view.dart (1)
- L29 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state

### lib/presentation/installments/installments_view.dart (1)
- L31 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state

### lib/presentation/installments/widgets/installment_summary_grid.dart (1)
- L24 `[VIEW_LOGIC:helper-method]` String _getUpcomingSubtitle( -> move to cubit/state getter/mapper

### lib/presentation/logout/logout_cubit/logout_cubit.dart (1)
- L14 `[CUBIT_EMIT_AFTER_AWAIT]` logout(): emit بعد await بدون isClosed -> if (isClosed) return;

### lib/presentation/notifications/notifications_view.dart (1)
- L22 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state

### lib/presentation/notifications/run_reminders_scan/run_reminders_sheet.dart (1)
- L27 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state

### lib/presentation/onboarding/onboarding_view.dart (1)
- L1 `[LONG_VIEW_FILE]` 395 سطر -> قسّمه widgets

### lib/presentation/register/cubit/register_cubit.dart (1)
- L22 `[CUBIT_EMIT_AFTER_AWAIT]` register(): emit بعد await بدون isClosed -> if (isClosed) return;

### lib/presentation/select_user_type/select_user_type_cubit/select_user_type_cubit.dart (1)
- L25 `[CUBIT_EMIT_AFTER_AWAIT]` selectUserType(): emit بعد await بدون isClosed -> if (isClosed) return;

### lib/presentation/send_otp/cubit/send_otp_cubit/send_otp_cubit.dart (1)
- L47 `[CUBIT_EMIT_AFTER_AWAIT]` sendOtp(): emit بعد await بدون isClosed -> if (isClosed) return;

### lib/presentation/transactions/get_list_transaction/get_list_transaction_cubit.dart (1)
- L37 `[CUBIT_MUTABLE_FIELD]` List<GetListTransactionsModel> _sortDescending(
    List<GetListTransactionsModel> items,
  ) {
    final List<GetListTransactionsModel> sorted =
        List<GetListTransactionsModel>.from(items)
          ..sort(
            (GetListTransactionsModel a, GetListTransactionsModel b) =>
                effectiveTransactionTime(b.transactionDate, b.createdAt)
                    .compareTo(
                      effectiveTransactionTime(a.transactionDate, a.createdAt),
                    ),
          ); -> move into State

### lib/presentation/transactions/pay_installment/pay_installment_sheet.dart (1)
- L45 `[VIEW_LOGIC:getIt]` getIt< -> move to cubit/state

### lib/presentation/transactions/transaction_form_cubit/transaction_form_cubit.dart (1)
- L56 `[HARDCODED_STRING]` مجموع الأقساط المخصصة ($sum) لا يساوي المبلغ الإجم

### lib/presentation/voice_note/get_voice_note_cubit/get_voice_note_cubit.dart (1)
- L19 `[CUBIT_MUTABLE_FIELD]` int currentPage = 1; -> move into State

### lib/presentation/voice_note/widgets/voice_notes_summary_card.dart (1)
- L35 `[VIEW_LOGIC:helper-method]` String _formatAmount( -> move to cubit/state getter/mapper
