# MIZAN — FULL PROJECT REFACTOR (ANTIGRAVITY AGENT)

نفّذ إعادة هيكلة شاملة للمشروع الحالي من أوله لآخره. لا تكتفِ بالتحليل أو كتابة خطة.
اعمل مباشرة على الملفات، Feature بعد Feature، مع الحفاظ الكامل على سلوك التطبيق وتصميم Mizan.

## 0) قواعد العمل الإلزامية
- أنت داخل جذر مشروع Flutter الحالي.
- اقرأ أولًا: README.md، MIZAN_PRODUCTION_RULES.md،
  MIZAN_MASTER_SPEC (1).md، MIZAN_AND_HOME_CARD_TASKS (1).md،
  REFACTOR_PROGRESS.md، وأي Feature Specs ذات صلة.
- افحص كل `lib/**/*.dart` و`test/**/*.dart` وموارد التصميم وDI وRoutes.
- أنشئ `.mizan_refactor/INITIAL_AUDIT.md` ثم واصل التنفيذ؛ لا تتوقف عند التقرير.
- نفّذ التغييرات تدريجيًا، ولا تستخدم Regex أو Global Replace لإعادة هيكلة منطق Dart.
- لا تطلب مني تأكيدًا بعد كل ملف. اتخذ القرار الآمن المتوافق مع نمط المشروع.
- إذا واجهت غموضًا قد يغيّر سلوكًا أو API، اترك الجزء كما هو وسجّل السبب بالتقرير.
- لا تقل إن كل شيء انتهى إلا بعد فحص كل Feature وتسجيل نتيجة واضحة لها.

## 1) نقل Logic من Views إلى المكان الصحيح
- الـ View مسؤولة عن تركيب وعرض UI وتمرير تفاعلات المستخدم.
- انقل Business Logic من View إلى Cubit/UseCase/Domain/Data layer حسب المسؤولية:
  validation، calculations، sorting/filtering، parsing/mapping،
  API/repository calls، async workflows، business decisions.
- لا تنقل كود الرسم والـ layout والـ animations إلى Cubit.
- اجعل Cubit مسؤولياته واضحة ومقسمة إلى methods صغيرة مفهومة.
- إذا كبر Cubit، افصل المسؤوليات المتماسكة إلى UseCase أو service مناسب،
  وليس لمجرد تقليل عدد الأسطر.
- حافظ على نمط Bloc/Cubit الحالي ولا تدخل State Management جديدًا.
- امنع emit بعد close، وعالج async races، وألغِ timers/subscriptions
  وتخلّص من controllers والموارد في lifecycle الصحيح.
- لا تضع navigation/dialog/snackbar داخل BlocBuilder أو BlocSelector.

## 2) منع Hardcoded UI Values
افحص كل ملفات Dart:
- أي نص ظاهر للمستخدم يوضع في strings resources/localization الحالية.
- أي لون يوضع أو يعاد استخدامه من ColorManager/theme resources.
- أي padding/margin/spacing/size/radius/font size/duration خاص بالتصميم
  يوضع أو يعاد استخدامه من values/design resources الحالية.
- ابحث أولًا عن قيمة موجودة؛ لا تنشئ duplicate constants.
- لا تترك قيم تصميم عشوائية مكتوبة مباشرة في Views أو Widgets.
- لا تحوّل قيم الـ domain أو API endpoints أو JSON keys أو enum/protocol
  أو date formats أو test fixtures إلى UI resources.
- لا تغيّر أي API contract أو serialized field/key.
- لا تنشئ constant بلا معنى لمجرد إخفاء رقم أو نص.

## 3) Widgets وClean Code
- استخرج الـ custom widgets الموجودة داخل build methods الكبيرة إلى ملفات
  مستقلة مناسبة داخل `widgets/` الخاصة بنفس الـ Feature.
- اجعل كل Widget في Feature التي تستخدمه؛ انقله إلى common/shared فقط
  إذا كان مستخدمًا فعلًا في أكثر من Feature.
- لا تنشئ ملفات كثيرة لتعبيرات صغيرة جدًا.
- حافظ على نفس UI pixel/layout/RTL/responsive behavior والـ animations.
- اجعل build methods واضحة وقصيرة قدر الإمكان، دون تفتيت مبالغ فيه.

## 4) تنظيم الملفات والمجلدات
- راجع كل أسماء ملفات ومجلدات Dart وصحح الأخطاء الإملائية والتناقضات الحقيقية.
- استخدم lowercase_with_underscores.
- اجمع الملفات المتناثرة في مكانها المنطقي حسب Feature وطبقة Clean Architecture.
- اجمع Models حسب المجال/Feature عندما يكون ذلك منطقيًا.
- ضع ملفات Freezed/JSON generated بجوار source model الخاص بها.
- اجمع request DTOs وresponse DTOs وmappers وdata sources
  وrepository implementations في مجلداتها الصحيحة.
- بعد أي move/rename حدّث كل imports/exports/part directives/DI/routes/tests.
- ابحث عن أي references قديمة وتأكد من عدم وجود ملفات مكررة أو orphan files.
- لا تغيّر أسماء JSON fields أو API properties حتى لو كان بها spelling غير مثالي.

## 5) Models وGenerated Files
- Models immutable وكل fields فيها final.
- التزم بأسلوب Freezed/Equatable والـ serialization المستخدم بالفعل بالمشروع.
- ضع defaults ومعالجة nullability عند model/mapper boundary وليس داخل UI.
- لا تستخدم var في تعريفات الـ Models.
- لا تعدّل يدويًا ملفات `.freezed.dart` أو `.g.dart` أو injectable generated files.
- أعد توليد الملفات بالأمر المناسب بعد تعديل source files.

## 6) Performance وLifecycle
- امنع الحسابات الثقيلة والمتكررة داخل build.
- تجنب rebuilds غير الضرورية وحافظ على BlocSelector/Builder boundaries المناسبة.
- لا توقف animations أو features لمجرد تحسين أرقام Performance دون فهم السبب.
- لا تعمل synchronous heavy work على UI thread إذا أمكن نقله بأمان.
- لا تغيّر سلوك refresh/loading/pagination أو ترتيب البيانات.
- لا تضع controllers أو animation objects في Cubit إلا إذا كان نمط المشروع
  يقتضي ذلك بوضوح؛ التزم بمالك الـ lifecycle الصحيح.

## 7) ممنوعات
- ممنوع تغيير UI design أو ألوان الهوية أو typography بصريًا.
- ممنوع حذف Feature أو زر أو route أو test أو asset بحجة التنظيف.
- ممنوع تغيير API URLs أو backend contracts أو Firebase config أو credentials.
- ممنوع تغيير package versions أو Android/iOS signing/release config.
- ممنوع تعديل `.mizan_patch_backup/` أو حذف محتوياته.
- ممنوع تعطيل lints أو إسكات warnings لإظهار نجاح وهمي.
- ممنوع Git reset/clean/force push أو التبديل إلى main أو عمل commit تلقائي.
- لا تضف dependencies إلا إذا كان ضروريًا جدًا ومبررًا؛ الأفضل استخدام الموجود.

## 8) ترتيب التنفيذ الإلزامي
A. Audit شامل لكل Features والطبقات والموارد والاختبارات.
B. أنشئ `.mizan_refactor/INITIAL_AUDIT.md` وفيه الملفات والمشكلة والدليل والأولوية.
C. نفّذ refactor لكل Feature، لا تتوقف بعد أول Feature أو بعد Home.
D. بعد كل مجموعة تغييرات: حدّث imports ثم format/analyze وابحث عن المراجع القديمة.
E. نفّذ `dart format lib test`.
F. إذا تغيرت Freezed/JSON/Injectable/Retrofit sources نفّذ:
   `dart run build_runner build --delete-conflicting-outputs`
G. نفّذ `flutter analyze`.
H. نفّذ `flutter test`، وإذا كان هناك اختبار يحتاج Firebase/platform plugin أو
   بيئة غير متاحة، سجّل اسم الاختبار والخطأ الحقيقي ولا تدّعِ نجاحه.
I. أصلح كل الأخطاء الناتجة عن تعديلاتك.
J. أعد فحص المشروع كله بحثًا عن المخالفات المتبقية.

## 9) التقارير المطلوبة
أنشئ:
- `.mizan_refactor/INITIAL_AUDIT.md`
- `.mizan_refactor/FINAL_REFACTOR_REPORT.md`
- `.mizan_refactor/REMAINING_ISSUES.md`

يجب أن يوضح التقرير النهائي:
- كل Feature تمت مراجعتها وحالتها.
- الملفات التي تم تعديلها/نقلها/إعادة تسميتها.
- Logic الذي خرج من Views وإلى أي Cubit/UseCase نُقل.
- Widgets التي تم استخراجها ومكانها.
- Hardcoded UI values التي تم نقلها إلى Resources.
- تنظيم Models/Requests/Responses/Mappers والملفات generated.
- Build Runner وFormat وAnalyze وTests والنتيجة الفعلية لكل أمر.
- المشاكل المتبقية أو المؤجلة وسبب عدم تغييرها.
- لا تستخدم عبارة "100% complete" إذا بقيت مخالفات أو اختبارات لم تعمل.

## 10) ابدأ الآن
ابدأ بفحص المشروع والملفات المرجعية، اكتب Audit، ثم نفّذ كل التغييرات الآمنة
على المشروع بالكامل. لا تكتفِ بإعطائي خطة أو أمثلة أو patch مقترح.
