/// Localized string tokens for Mizan (ميزان) based on the Figma UI/UX Redesign
class AppStrings {
  // ── Added by mizan patch ───────────────────────────────
  static const String homeWelcomeUser = 'مرحباً بك';
  static const String homeDefaultShop = 'محل ميزان التجاري';
  static const String currencyEgp = 'ج.م';
  static const String statsLoadingSummary = 'جاري جلب الإحصائيات العامة...';
  static const String statsLoadingMonth = 'جاري جلب إحصائيات الشهر...';
  static String statsLoadingDay(String date) =>
      'جاري جلب إحصائيات يوم $date...';
  static const String statsErrorSummary = 'تعذر تحميل الإحصائيات';
  static const String statsErrorMonth = 'تعذر تحميل إحصائيات الشهر';
  static const String statsErrorDay = 'تعذر تحميل إحصائيات اليوم';
  static const String profileLoading = 'جاري تحميل معلومات الملف الشخصي...';
  static const String profileLoadError = 'خطأ في جلب بيانات الملف الشخصي';
  static const String txListLoading = 'جاري جلب قائمة المعاملات...';
  static const String txListLoadError = 'تعذر تحميل قائمة المعاملات';
  static const String txGroupPrevious = 'معاملات سابقة';
  static const List<String> daysArabic = <String>[
    'الإثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس',
    'الجمعة',
    'السبت',
    'الأحد',
  ];
  static const List<String> monthsArabic = <String>[
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];
  static String txGroupToday(String day, int d, String month) =>
      'اليوم - $day $d $month';
  static String txGroupYesterday(String day, int d, String month) =>
      'أمس - $day $d $month';
  static String txGroupDate(String day, int d, String month, int year) =>
      '$day $d $month $year';

  // --- Branding ---
  static const String appName = "ميزان";
  static const String appNameEn = "MIZAN";
  static const String appTagline = "دفتر المحاسبة الذكي";

  // --- Common Actions ---
  static const String ok = "موافق";
  static const String cancel = "إلغاء";
  static const String save = "حفظ";
  static const String edit = "تعديل";
  static const String delete = "حذف";
  static const String confirm = "تأكيد";
  static const String apply = "تطبيق";
  static const String reset = "إعادة تعيين";
  static const String retry = "إعادة المحاولة";
  static const String tryAgain = "حاول مجدداً";
  static const String search = "بحث...";
  static const String filter = "فلترة";
  static const String share = "مشاركة";
  static const String viewAll = "عرض الكل";
  static const String next = "التالي";
  static const String skip = "تخطي";
  static const String startNow = "ابدأ الآن";
  static const String submit = "إرسال";
  static const String loading = "جاري التحميل...";

  // --- Notifications Feature ---
  static const String notificationsSubtitle =
      "تذكيرات الأقساط وتنبيهات العملاء";
  static const String notificationsFilterAll = "الكل";
  static const String notificationsFilterUnread = "غير مقروءة";
  static const String markAllAsRead = "تعليم الكل كمقروء";
  static const String notificationsLoading = "جاري جلب الإشعارات...";
  static const String notificationsLoadError = "تعذر تحميل الإشعارات";
  static const String notificationsEmpty = "لا توجد إشعارات حتى الآن";
  static const String notificationsUnreadEmpty = "لا توجد إشعارات غير مقروءة";
  static const String markReadFailed = "فشل تحديث حالة الإشعار";
  static const String markAllLoading = "جاري تعليم الإشعارات كمقروءة...";
  static const String markAllFailed = "تعذر تعليم الإشعارات كمقروءة";
  static const String notificationsToday = "اليوم";
  static const String notificationsYesterday = "أمس";
  static const String notificationsOlder = "أقدم";
  // reminders sheet (7.4)
  static const String runRemindersTitle = "إرسال التذكيرات الآن";
  static const String runRemindersDescription =
      "سيفحص النظام الأقساط المستحقة بعد 3 أيام، وبعد يوم، وفي نفس اليوم.";
  static const String runRemindersInApp = "إشعار داخل التطبيق لك";
  static const String runRemindersEmail =
      "إيميل تذكير للعميل (لو مسجّل له بريد إلكتروني)";
  static const String runRemindersNoEmailNote =
      "العميل المسجّل بالاسم فقط ولا يملك بريداً إلكترونياً لن يصله إيميل. أضف بريده من بيانات الطرف.";
  static const String runRemindersConfirm = "إرسال الآن";
  static const String runRemindersLoading =
      "جاري فحص الأقساط وإرسال التذكيرات...";
  static const String runRemindersFailed = "تعذر تشغيل التذكيرات";
  static const String runRemindersDone = "تم تشغيل التذكيرات";
  static const String runRemindersProcessedSuffix = "تذكير تمت معالجته";

  // --- Navigation Tabs ---
  static const String home = "الرئيسية";
  static const String transactions = "المعاملات";
  static const String financialTransactions = "المعاملات المالية";
  static const String transactionsSubtitle = "أضف وتتبع الدفاتر";
  static const String searchTransactionsHint =
      "ابحث برقم المعاملة أو الطرف الثاني...";
  static const String allTransactions = "الكل";
  static const String today = "اليوم";
  static const String yesterday = "أمس";
  static const String contacts = "العملاء";
  static const String installments = "الأقساط";
  static const String installmentsHistory = "سجل الأقساط";
  static const String analytics = "التقارير";
  static const String notifications = "التنبيهات";
  static const String settings = "الإعدادات";
  static const String profile = "الملف الشخصي";

  // --- Financial Actions ---
  static const String quickSale = "بيع";
  static const String quickPurchase = "شراء";
  static const String quickCollect = "تحصيل";
  static const String quickPay = "دفع";

  static const String newTransaction = "تسجيل معاملة جديدة";
  static const String newContact = "إضافة عميل جديد";
  static const String newInstallment = "إنشاء خطة أقساط";
  static const String voiceRecording = "تسجيل صوتي ذكي";

  // --- Financial Dashboard Labels ---
  static const String totalBalance = " صافي إجمالي الرصيد هذا الشهر";
  static const String totalDebts = "(الشهر)المبيعات";
  static const String totalPayables = "(الشهر)المشتريات";
  static const String sales = "المبيعات";
  static const String purchases = "المشتريات";
  static const String collections = "التحصيلات";
  static const String payments = "المدفوعات";
  static const String egp = "جنيه";
  static const String egpSymbol = "EGP";

  // --- Empty States ---
  static const String noTransactionsTitle = "لا توجد عمليات مسجلة حتى الآن";
  static const String noTransactionsSubtitle =
      "ابدأ بضبط دفترك المالي وإدخال أول عملية بيع، شراء أو تحصيل مالي لتبدأ في مراجعة تقاريرك الفورية.";
  static const String recordFirstTransaction = "سجل أول عملية الآن";
  static const String noContactsTitle = "لا يوجد عملاء مضافون";
  static const String noInstallmentsTitle = "لا توجد أقساط نشطة";

  // --- Onboarding ---
  static const String onBoardingTitle1 = "الدفتر المالي الرقمي";
  static const String onBoardingSubTitle1 =
      "تخلص من الدفاتر الورقية المعقدة. ميزان يمنحك سجلاً مالياً رقمياً آمناً لتوثيق مبيعاتك ومشترياتك بكل سهولة ويسر.";

  static const String onBoardingTitle2 = "التذكير ثنائي الاتجاه";
  static const String onBoardingSubTitle2 =
      "أرسل تذكيرات تلقائية بعملائك عبر الايميل والرسائل القصيرة. ميزان يتيح للطرفين تأكيد الدفع وتحديث السجلات بشكل متبادل وفوري.";

  static const String onBoardingTitle3 = "التسجيل الصوتي الذكي";
  static const String onBoardingSubTitle3 =
      "لا وقت للكتابة؟ سجل المعاملة بصوتك، وسيقوم الذكاء الاصطناعي في ميزان بتحليلها وإدخالها فوراً في حساباتك بدقة متناهية.";

  // --- Auth & Session ---
  static const String loginTitle = "تسجيل الدخول";
  static const String loginSubtitle = "أدخل رقم هاتفك لتسجيل الدخول إلى حسابك";
  static const String phoneNumber = "رقم الهاتف";
  static const String verificationCode = "رمز التحقق";
  static const String enterOtp = "أدخل الرمز المكون من 6 أرقام";
  static const String resendCode = "إعادة إرسال الرمز";
  static const String authSuccess = "تم تأكيد الدخول بنجاح";
  static const String sessionExpired = "انتهت صلاحية الجلسة";
  static const String sessionExpiredMsg =
      "يرجى تسجيل الدخول مرة أخرى لحماية أمان بياناتك.";
  static const String rateLimitExceeded = "تجاوز حد الطلبات";
  static const String offlineMode = "أنت تعمل الآن دون اتصال بالإنترنت";

  // --- Select User Type / Account Setup (Figma Node #2025:10) ---
  static const String accountSetupTitle = "إعداد الحساب";
  static const String accountSetupSubtitle =
      "حدد نوع استخدامك للتطبيق وأدخل تفاصيل نشاطك التجاري";
  static const String accountType = "نوع الحساب";
  static const String merchantTypeTitle = "صاحب محل / تاجر";
  static const String merchantTypeSubtitle =
      "لتسجيل المبيعات، المشتريات، وتتبع حسابات العملاء والأقساط";
  static const String customerTypeTitle = "عميل / مندوب";
  static const String customerTypeSubtitle =
      "لمتابعة فواتيرك، مدفوعاتك، والأقساط المستحقة عليك للتجار";
  static const String businessInfo = "بيانات النشاط التجاري";
  static const String shopNameLabel = "اسم المحل / النشاط";
  static const String shopNameHint = "محل ميزان التجاري";
  static const String shopNameRequired = "اسم المحل أو النشاط التجاري مطلوب";
  static const String addressLabel = "العنوان";
  static const String addressHint = "مثال: القاهرة، مصر";
  static const String setLocation = "تحديد الموقع";
  static const String step3Of3 = "الخطوة ٣ من ٣";
  static const String confirmAndContinue = "تأكيد ومتابعة";

  // --- Error & Exception Handling (API Compatibility) ---
  static const String success = "نجاح";
  static const String badRequestError = "طلب غير صالح";
  static const String noContent = "لا يوجد محتوى";
  static const String forbiddenError = "طلب محظور";
  static const String unauthorizedError = "غير مصرح بالدخول";
  static const String notFoundError = "العنصر غير موجود";
  static const String conflictError = "تعارض في البيانات";
  static const String internalServerError = "حدث خطأ في الخادم";
  static const String unknownError = "حدث خطأ غير متوقع";
  static const String timeoutError = "انتهت مهلة الاتصال";
  static const String defaultError = "حدث خطأ ما، يرجى المحاولة لاحقاً";
  static const String cacheError = "خطأ في قراءة الذاكرة المؤقتة";
  static const String noInternetError = "يرجى التحقق من اتصالك بالإنترنت";
  static const String noRouteFound = "الصفحة غير موجودة";

  // --- Contacts Feature ---
  static const String addContact = "إضافة طرف";
  static const String editContact = "تعديل بيانات الطرف";
  static const String contactName = "اسم الطرف";
  static const String notes = "ملاحظات";
  static const String contactEmail = "البريد الإلكتروني";
  static const String markAsVip = "عميل مميز";
  static const String allContacts = "الكل";
  static const String vipContacts = "العملاء المميزون";
  static const String noContactsYet = "لا يوجد عملاء حتى الآن";
  static const String searchContacts = "ابحث بالاسم أو رقم الهاتف";
  static const String totalTransactions = "عدد العمليات";
  static const String totalAmount = "إجمالي التعاملات";
  static const String deleteContactConfirm = "هل أنت متأكد من حذف هذا الطرف؟";
  static const String contactDeleted = "تم حذف الطرف بنجاح";
  static const String nameLettersOnly = "اسم الطرف يجب أن يحتوي على أحرف فقط";

  // --- Figma Specific UI Strings (Nodes: #3:206, #2025:647, #3:1402, #2175:14, #3:1234, #2175:84) ---
  static const String contactsDirectory = "دليل الأطراف";
  static const String contactsSubtitle = "العملاء والموردين المسجلين";
  static const String searchContactsHint = "البحث عن عميل أو مورد...";
  static const String vipClientBadge = "عميل VIP";
  static const String vipSubtitle = "شركاء النجاح الأكثر نشاطاً";
  static const String vipStatsTitle = "إحصائيات عملاء VIP";
  static const String vipTopClients = "كبار العملاء";
  static const String totalVipClients = "إجمالي العملاء المميزين";
  static const String totalPagesTitle = "إجمالي الصفحات";
  static const String pages = "صفحات";
  static const String client = "عميل";
  static const String latest = "الأحدث";
  static const String oldest = "الأقدم";
  static const String phoneCall = "اتصال هاتفي";
  static const String sendReminder = "إرسال تذكير";
  static const String addNewContactTitle = "إضافة طرف جديد";
  static const String addContactSubtitle = "تسجيل عميل، مورد، أو شريك";
  static const String clientOrBusinessName = "اسم العميل / المؤسسة *";
  static const String personalPhoneNumber = "رقم الجوال الشخصي";
  static const String optionalNotes = "ملاحظات (اختياري)";
  static const String notesHint = "أضف ملاحظة عن العميل أو المورد...";
  static const String saveContactToDirectory = "حفظ الطرف في الدليل";
  static const String editContactSubtitle = "تحديث معلومات العميل أو المورد";
  static const String optionalEmail = "البريد الإلكتروني (اختياري)";
  static const String markAsVipToggle = "تحديد كعميل مميز (VIP)";
  static const String saveChanges = "حفظ التعديلات";
  static const String clientDetails = "تفاصيل العميل";
  static const String financialProfile = "الملف المالي الشخصي";
  static const String totalAccountBalance = "إجمالي الحساب";
  static const String transactionUnit = "عملية";
  static const String whatsapp = "واتساب";
  static const String call = "اتصال";
  static const String recentTransactions = "سجل آخر المعاملات";
  static const String clientCollection = "تحصيل عملاء";
  static const String accountPayment = "دفعة من الحساب";
  static const String purchaseSupplier = "مشتريات";
  static const String cash = "كاش";
  static const String credit = "آجل";
  static const String deleteContactQuestion = "حذف الطرف؟";
  static const String finalDelete = "حذف نهائي";
  static const String deleteContactWarning =
      "سيتم حذف بيانات هذا الطرف وجميع بيانات المعاملات والأقساط الخاصة به نهائياً. لا يمكن التراجع عن هذا الإجراء بعد إتمامه.";

  // --- Profile Feature ---
  static const String profileAccountInfo = "معلومات الحساب";
  static const String profileFullName = "الاسم الكامل";
  static const String profileEmail = "البريد الإلكتروني";
  static const String profileAccountStatus = "حالة الحساب";
  static const String profileUserType = "نوع المستخدم";
  static const String profileShopInfo = "بيانات المحل / النشاط";
  static const String profileNoName = "بدون اسم";
  static const String profileActive = "نشط";
  static const String profileInactive = "غير نشط";
  static const String profileLogout = "تسجيل الخروج";
  static const String profileLogoutConfirmTitle = "تسجيل الخروج";
  static const String profileLogoutConfirmMsg =
      "هل أنت متأكد من رغبتك في تسجيل الخروج من التطبيق؟";

  // --- Transaction Details (Figma Node #3:1126) ---
  static const String txDetailsTitle = "تفاصيل العملية";
  static const String txDetailsSubtitle = "بيانات العملية المالية";
  static const String txDetailsLoading = "جاري جلب تفاصيل العملية...";
  static const String txDetailsErrorTitle = "تعذر تحميل تفاصيل العملية";
  static const String txDetailsTransactionInfo = "بيانات العملية";
  static const String txDetailsContactLabel = "الطرف الثاني";
  static const String txDetailsTypeLabel = "نوع العملية";
  static const String txDetailsAmountLabel = "المبلغ الإجمالي";
  static const String txDetailsPaymentMethodLabel = "طريقة الدفع";
  static const String txDetailsDateLabel = "تاريخ العملية";
  static const String txDetailsInstallmentsTitle = "جدول الأقساط";
  static const String txDetailsInstallmentNo = "القسط";
  static const String txDetailsInstallmentDueDate = "تاريخ الاستحقاق";
  static const String txDetailsInstallmentAmount = "المبلغ";
  static const String txDetailsInstallmentStatus = "الحالة";
  static const String txDetailsStatusPaid = "مدفوع";
  static const String txDetailsStatusPending = "معلق";
  static const String txDetailsCashPayment = "كاش";
  static const String txDetailsInstallmentPayment = "تقسيط";
  static const String txDetailsSaleType = "بيع";
  static const String txDetailsPurchaseType = "شراء";
  static const String txDetailsCollectType = "تحصيل";
  static const String txDetailsPayType = "دفع";

  static const String txDetailsNumberPrefix = "عملية رقم #";
  static const String txDetailsPaymentPlan = "نظام السداد";
  static const String txDetailsPaid = "المدفوع";
  static const String txDetailsRemaining = "المتبقي";
  static const String txDetailsOverdue = "متأخر";
  static const String txDetailsUpcoming = "قادم";
  static const String txDetailsNotes = "ملاحظات المعاملة";
  static const String txDetailsDelete = "حذف المعاملة";
  static const String txDetailsEdit = "تعديل البيانات";
  static const String txDetailsPurchaseSupplier = "شراء من مورد";
  static const String txDetailsSaleCustomer = "بيع لعميل";
  static const String txDetailsInstallmentPurchase = "معاملة شراء بالتقسيط";
  static const String txDetailsInstallmentSale = "معاملة بيع بالتقسيط";
  static const String txDetailsCashTransaction = "معاملة كاش";
  static const String txDetailsAutomaticInstallment = "تقسيط تلقائي";
  static const String txDetailsCustomInstallment = "تقسيط مخصص";
  static const String txDetailsFullPayment = "دفع كامل (كاش)";

  // --- Voice Notes Feature ---
  static const String voiceNotesTitle = "الملاحظات الصوتية";
  static const String voiceNotesSubtitle =
      "سجل المذكرات والمعاملات الصوتية الذكية";
  static const String newVoiceNote = "ملاحظة صوتية جديدة";
  static const String voiceNoteDetails = "تفاصيل الملاحظة الصوتية";
  static const String recordVoiceNote = "تسجيل الملاحظة";
  static const String tapToRecord = "اضغط لبدء التسجيل الصوتي";
  static const String recordingInProgress = "جاري التسجيل الصوتي...";
  static const String stopRecording = "إيقاف التسجيل";
  static const String rerecord = "إعادة التسجيل";
  static const String audioPreview = "معاينة التسجيل الصوتي";
  static const String saveVoiceNote = "حفظ الملاحظة الصوتية";
  static const String convertToTransaction = "تحويل إلى معاملة مسجلة";
  static const String deleteVoiceNote = "حذف الملاحظة";
  static const String operationTypeLabel = "نوع العملية";
  static const String amountLabel = "المبلغ";
  static const String amountRequired = "المبلغ يجب أن يكون أكبر من صفر";
  static const String partyNameLabel = "الطرف الثاني";
  static const String partyNameHint = "اسم العميل أو المورد...";
  static const String operationDateLabel = "تاريخ العملية";
  static const String voiceNoteNotesLabel = "ملاحظات وتفريغ صوتي";
  static const String voiceNoteNotesHint =
      "اكتب تفريغ التسجيل أو أي ملاحظات إضافية...";
  static const String noVoiceNotesTitle = "لا توجد ملاحظات صوتية مسجلة";
  static const String noVoiceNotesSubtitle =
      "سجل معاملاتك اليومية بصوتك وسيقوم النظام بحفظها لمساعدتك في تحويلها لمعاملات مالية.";
  static const String recordFirstVoiceNote = "تسجيل أول ملاحظة الآن";
  static const String voiceNoteSavedSuccess = "تم حفظ الملاحظة الصوتية بنجاح";
  static const String featureComingSoon =
      "هذه الميزة ستتوفر قريباً مع تحديث النظام";

  // --- Installments Feature (Figma Nodes #3:300 & #2303:4184) ---
  static const String installmentsDashboardTitle = "متابعة الأقساط والديون";
  static const String installmentsHistoryTitle = "سجل الأقساط";
  static const String installmentsHistorySubtitle = "متابعة حالات السداد";
  static const String activePlans = "خطط نشطة";
  static const String clientsUnderActiveFollowUp = "عملاء تحت المتابعة الفورية";
  static const String installmentPlansSection = "خطط التقسيط";
  static const String viewFullHistory = "عرض السجل الكامل";
  static const String recordPayment = "تسجيل السداد";
  static const String phoneCallAction = "اتصال";
  static const String overdueStatus = "متأخر";
  static const String dueTodayStatus = "مستحق اليوم";
  static const String upcomingStatus = "قادم";
  static const String paidStatus = "تم تحصيله";
  static const String settledStatus = "مسدد";
  static const String regularStatus = "منتظم";
  static const String mustPayToday = "يجب السداد اليوم";
  static const String mustPayBeforeEndOfDay = "يجب السداد قبل نهاية اليوم";
  static const String duringCurrentMonth = "خلال الشهر الجاري";
  static const String nextInstallmentDueDate = "موعد الدفعة القادمة";
  static const String totalLabel = "إجمالي";
  static const String paidLabel = "مسدد";
  static const String remainingLabel = "متبقي";
  static const String installmentsSchedule = "الأقساط";
  static const String allHistoryFilter = "الكل";
  static const String overdueHistoryFilter = "متأخرة";
  static const String dueTodayHistoryFilter = "تستحق اليوم";
  static const String upcomingHistoryFilter = "القادمة";
  static const String paidHistoryFilter = "المدفوعة";
  static const String loadMore = "تحميل المزيد";
  static const String pagePrefix = "صفحة";
  static const String ofPages = "من";
  static const String paidOnDate = "تم السداد في";
  static const String overdueDaysCount = "متأخر";
  static const String daysUnit = "يوماً";
  static const String dayUnit = "يوم";
  static const String untilDate = "حتى";
  static const String installmentsCountSuffix = "أقساط";
  static const String installmentCountSuffix = "قسط";
  static const String paymentsCountSuffix = "دفعات";
  static const String paymentCountSuffix = "دفعة";
  static const String ofPayments = "من";
  static const String noActivePlans = "لا توجد خطط أقساط نشطة حالياً";
  static const String noHistoryItems = "لا توجد أقساط في هذه الحالة";
  static const String earliestDueDatePrefix = "أقرب استحقاق:";
  static const String upcomingInstallmentsPeriod = "استحقاقات قادمة";

  // --- Assistant Feature (يا ميزان) ---
  static const String assistantTitle = "يا ميزان";
  static const String assistantThinking = "جاري التفكير...";
  static const String assistantExecuting = "جاري تنفيذ العملية...";
  static const String assistantErrorRateLimit =
      "تم تجاوز حد الطلبات، يرجى الانتظار قليلاً ثم المحاولة مجدداً.";
  static const String assistantEmptyTextError = "لا يمكن إرسال رسالة فارغة.";
  static const String assistantMaxCharsError =
      "لا يمكن أن تتجاوز الرسالة 500 حرف.";
  static const String assistantActionExpired =
      "انتهت مهلة تأكيد العملية، يرجى إعادة الطلب.";
  static const String assistantSessionReset =
      "تم مسح سياق المحادثة وبدأت جلسة جديدة.";
  static const String assistantRetry = "إعادة المحاولة";
  static const String assistantConfirmSuccess = "تم تنفيذ الإجراء بنجاح.";
  static const String assistantConfirmCancelled = "تم إلغاء الإجراء.";
  static const String assistantMicBusy = "الميكروفون قيد الاستخدام حالياً.";
  static const String assistantPermissionDenied =
      "يرجى منح إذن استخدام الميكروفون لاستخدام الإدخال الصوتي.";
  static const String assistantPermissionPermanentlyDenied =
      "تم رفض إذن الميكروفون بشكل دائم، يرجى تفعيله من إعدادات الهاتف.";
  static const String assistantSpeechInitError = "تعذر تهيئة التعرف على الصوت.";
  static const String assistantListening = "جاري الاستماع...";
  static const String assistantReviewing = "مراجعة النص الصوتي...";

  // --- Voice Notes Summary Feature ---
  static const String voiceSummaryPeriodToday = "اليوم";
  static const String voiceSummaryPeriodYesterday = "أمس";
  static const String voiceSummaryPeriodThisWeek = "هذا الأسبوع";
  static const String voiceSummaryPeriodLastWeek = "الأسبوع الماضي";
  static const String voiceSummaryPeriodThisMonth = "هذا الشهر";
  static const String voiceSummaryPeriodLastMonth = "الشهر الماضي";
  static const String voiceSummaryPeriodCustom = "فترة مخصصة";
  static const String voiceSummaryNetTitle = "صافي الملاحظات الصوتية";
  static const String voiceSummarySalesLabel = "المبيعات";
  static const String voiceSummaryPurchasesLabel = "المشتريات";
  static const String voiceSummaryOperationsSuffix = "عملية";
  static const String voiceSummaryCurrencyEgp = "EGP";
  static const String voiceSummaryCurrencyAr = "ج.م";
  static const String voiceSummarySelectDateRange = "اختر الفترة المخصصة";

  // ── auto-extracted by mizan_refactor ──
  static const String assistantVoiceCubitText1 = 'مسمعتش حاجة، جرّب تاني';
  static const String assistantUiSignalsText1 = 'بسمعك… تكلّم الآن';
  static const String assistantUiSignalsText2 = 'ثانية واحدة...';
  static const String assistantUiSignalsText3 = 'بتكلم…';
  static const String assistantUiSignalsText4 = 'راجع الكلام وعدّل لو عايز';
  static const String assistantUiSignalsText5 = 'حصلت مشكلة، جرّب تاني';
  static const String assistantUiSignalsText6 = 'مساعدك الذكي في حسابات المحل';
  static String comparisonText1(Object? p1) => 'امبارح كان $p1';
  static const String comparisonText2 = 'جديد';
  static const String comparisonText3 = 'ثابت تقريباً';
  static const String comparisonText4 = 'عن اليوم اللي قبله';
  static const String comparisonText5 = 'عن الفترة اللي قبلها';
  static const String countUpNumberText1 = ' جنيه';
  static const String suggestionsText1 = 'مبيعات النهارده كام؟';
  static const String suggestionsText2 = 'مين متأخر عليا؟';
  static const String suggestionsText3 = 'امبارح حصل إيه؟';
  static const String suggestionsText4 = 'المشتريات النهارده كام؟';
  static const String suggestionsText5 = 'اشتريت بكام الشهر ده؟';
  static const String suggestionsText6 = 'مبيعات الشهر اللي فات؟';
  static const String suggestionsText7 = 'الديون كام؟';
  static const String suggestionsText8 = 'إيه الأقساط الجاية؟';
  static const String suggestionsText9 = 'افتح الإشعارات';
  static const String assistantChatSectionsText1 =
      'مفيش عملية بتتسجّل من غير تأكيدك';
  static const String assistantChatSectionsText2 = 'مين عليه فلوس متأخرة؟';
  static const String assistantChatSectionsText3 = 'مشتريات الشهر كام؟';
  static const String assistantChatSectionsText4 = 'إجمالي الديون كام؟';
  static const String assistantChatSectionsText5 =
      'اضغط وتكلم أو اكتب سؤالك...';
  static const String assistantMessageSectionsText1 = '؟';
  static String assistantMessageSectionsText2(Object? p1) => 'استحقاق: $p1';
  static const String assistantMessageSectionsText3 = 'مراجعة وتأكيد العملية';
  static const String assistantMessageSectionsText4 = 'انتهت الصلاحية';
  static const String assistantMessageSectionsText5 = 'تأكيد وحفظ';
  static const String assistantMessageSectionsText6 =
      'لم يتم تسجيل المعاملة لانتهاء المهلة الزمنية. أعد الطلب مرة أخرى.';
  static const String thinkingCounterWidgetText1 =
      'استغرق وقتاً أطول من المعتاد...';
  static const String userBubbleText1 = 'فشل الإرسال • إعادة المحاولة';
  static const String voiceRecordingCardsText1 =
      'جارِ الاستماع وتحويل صوتك لكلام...';
  static const String voiceRecordingCardsText2 = 'اكتب أو عدّل النص هنا...';
  static const String voiceRecordingCardsText3 = 'كمّل كلام';
  static const String voiceRecordingCardsText4 = 'أعد التسجيل';
  static const String voiceRecordingCardsText5 = 'إذن الميكروفون مطلوب';
  static const String voiceRecordingCardsText6 =
      'يحتاج المساعد الذكي لإذن الميكروفون لتحويل كلامك لنصوص واستعلامات.';
  static const String voiceRecordingCardsText7 = 'فتح إعدادات الهاتف';
  static const String voiceRecordingCardsText8 = 'منح الإذن';
  static const String voiceRecordingPanelText1 = 'حدث خطأ أثناء التسجيل';
  static const String authVerificationText1 =
      'يرجى إدخال أرقام فقط (0-9). الحروف غير مقبولة';
  static const String authVerificationText2 =
      'الرمز الملصق يحتوي على حروف أو رموز غير رقمية';
  static const String authVerificationText3 =
      'يرجى إدخال جميع أرقام رمز التحقق الـ 6';
  static const String authVerificationText4 =
      'يرجى التأكد من البريد الإلكتروني';
  static const String authVerificationText5 =
      'أدخل رمز التحقق المكون من 6 أرقام المرسل إلى:';
  static const String authVerificationText6 = 'بريدك الإلكتروني';
  static const String authVerificationText7 = 'تم إدخال الرمز بنجاح بالكامل';
  static const String authVerificationText8 = 'تم تأكيد الحساب بنجاح';
  static const String authVerificationText9 =
      'مرحباً بك في ميزان!\nتم التحقق من بريدك الإلكتروني بنجاح وتسجيل دخولك إلى التطبيق.';
  static const String authVerificationText10 = 'المتابعة إلى التطبيق';
  static const String verifyOtpCubitText1 = 'جاري التحقق';
  static const String verifyOtpCubitText2 = 'جاري مطابقة رمز التحقق المدخل...';
  static const String verifyOtpCubitText3 = 'فشل التحقق';
  static const String importantNoticeCardText1 = '⚠️ تنبيه مهم';
  static const String importantNoticeCardText2 =
      'رمز التحقق قد يصل إلى مجلد الرسائل غير المرغوب فيها (Spam) في بريدك الإلكتروني. يرجى مراجعة هذا المجلد إذا لم تجد الرسالة في البريد الوارد خلال دقيقة.';
  static const String stateRendererText1 = 'جاري المعالجة...';
  static const String stateRendererText2 = 'فشلت العملية';
  static const String stateRendererText3 = 'حدث خطأ';
  static const String stateRendererText4 = 'لا توجد بيانات متاحة';
  static const String contactFormCubitText1 = 'يرجى إدخال اسم الطرف';
  static const String contactFormCubitText2 = 'حقل مطلوب';
  static const String contactFormCubitText3 = 'خطأ في الاسم';
  static const String contactFormCubitText4 = 'يرجى إدخال رقم الهاتف';
  static const String contactFormCubitText5 = 'جاري إضافة الطرف...';
  static const String contactFormCubitText6 = 'جاري تعديل بيانات الطرف...';
  static const String contactFormCubitText7 = 'تعذر إضافة الطرف';
  static const String contactFormCubitText8 = 'تعذر تعديل بيانات الطرف';
  static const String contactFormViewText1 = 'مثال: محمود حسن إبراهيم';
  static const String contactProfileCubitText1 = 'جاري جلب سجل الطرف المالي...';
  static const String contactProfileCubitText2 = 'تعذر تحميل ملف الطرف';
  static const String contactProfileCubitText3 = 'فشل تحديث حالة التمييز';
  static const String contactProfileCubitText4 = 'جاري الحذف';
  static const String contactProfileCubitText5 = 'جاري حذف الطرف...';
  static const String contactProfileCubitText6 = 'فشل الحذف';
  static const String contactProfileViewText1 = 'إضافة معاملة جديدة';
  static String contactProfileViewText2(Object? contactName) =>
      'مع $contactName';
  static const String contactProfileViewText3 = 'تسجيل عملية بيع';
  static const String contactProfileViewText4 = 'فاتورة مبيعات للعميل';
  static const String contactProfileViewText5 = 'تسجيل عملية شراء';
  static const String contactProfileViewText6 = 'فاتورة مشتريات من المورد';
  static const String contactsCubitText1 = 'أ';
  static const String contactsCubitText2 = 'جاري جلب قائمة العملاء...';
  static const String contactsCubitText3 = 'تعذر تحميل العملاء';
  static const String contactCardText1 = 'ط';
  static const String contactProfileContentText1 = 'إضافة عملية';
  static const String customersEmptySliverText1 =
      'لا يوجد عملاء مميزون مسجلون حالياً';
  static const String insightsServiceText1 = 'غير محدد';
  static String insightsServiceText2(Object? p1) =>
      '📈 مبيعاتك تمثّل $p1% من إجمالي حركة الشهر';
  static const String insightsServiceText3 =
      '⚠️ مشترياتك أعلى من المبيعات هذا الشهر';
  static String insightsServiceText4(Object? p1) =>
      '📈 إجمالي مبيعات الشهر $p1 ج.م';
  static const String heroBalanceCardText1 =
      'بطاقة صافي إجمالي الرصيد هذا الشهر، انقر لعرض تقارير الحسابات';
  static const String recentTransactionsSectionText1 = 'آخر العمليات';
  static const String transactionItemTileText1 = 'فاتورة مبيعات نقدية';
  static const String transactionItemTileText2 = 'فاتورة مبيعات آجل';
  static const String transactionItemTileText3 = 'شراء بضاعة (نقدي)';
  static const String transactionItemTileText4 = 'شراء بضاعة (آجل)';
  static const String transactionItemTileText5 = 'تحصيل دفعة مالية';
  static const String transactionItemTileText6 = 'سداد دفعة للمورد';
  static const String transactionItemTileText7 = 'م';
  static const String transactionItemTileText8 = 'ص';
  static const String transactionItemTileText9 = 'يناير';
  static const String transactionItemTileText10 = 'فبراير';
  static const String transactionItemTileText11 = 'مارس';
  static const String transactionItemTileText12 = 'أبريل';
  static const String transactionItemTileText13 = 'مايو';
  static const String transactionItemTileText14 = 'يونيو';
  static const String transactionItemTileText15 = 'يوليو';
  static const String transactionItemTileText16 = 'أغسطس';
  static const String transactionItemTileText17 = 'سبتمبر';
  static const String transactionItemTileText18 = 'أكتوبر';
  static const String transactionItemTileText19 = 'نوفمبر';
  static const String transactionItemTileText20 = 'ديسمبر';
  static String transactionItemTileText21(
    Object? day,
    Object? p2,
    Object? timeStr,
  ) => '$day $p2، $timeStr';
  static String transactionItemTileText22(Object? amountPrefix, Object? p2) =>
      '$amountPrefix$p2 ج.م';
  static const String transactionItemTileText23 = 'معاملة بدون اسم';
  static const String installmentsDashboardCubitText1 =
      'جاري جلب لوحة متابعة الأقساط...';
  static const String installmentsDashboardCubitText2 =
      'تعذر تحميل لوحة متابعة الأقساط';
  static const String installmentsHistoryCubitText1 = 'جاري جلب سجل الأقساط...';
  static const String installmentsHistoryCubitText2 = 'تعذر تحميل سجل الأقساط';
  static const String installmentStatusStyleText1 = 'دفعة أولى';
  static const String installmentStatusStyleText2 = 'دفعة ثانية';
  static const String installmentStatusStyleText3 = 'دفعة ثالثة';
  static const String installmentStatusStyleText4 = 'دفعة رابعة';
  static const String installmentStatusStyleText5 = 'دفعة خامسة';
  static const String installmentStatusStyleText6 = 'دفعة سادسة';
  static const String installmentStatusStyleText7 = 'دفعة سابعة';
  static const String installmentStatusStyleText8 = 'دفعة ثامنة';
  static const String installmentStatusStyleText9 = 'دفعة تاسعة';
  static const String installmentStatusStyleText10 = 'دفعة عاشرة';
  static const String installmentStatusStyleText11 = 'دفعة حادية عشرة';
  static const String installmentStatusStyleText12 = 'دفعة ثانية عشرة';
  static const String quickCollectViewText1 = 'تسجيل عملية تحصيل مالي';
  static const String quickCollectViewText2 =
      'شاشة توثيق سندات القبض والتحصيلات النقدية من العملاء. جاهزة للربط مع الـ Cubit والـ API.';
  static const String quickPayViewText1 = 'تسجيل عملية دفع / مصروفات';
  static const String quickPayViewText2 =
      'شاشة توثيق سندات الصرف وسداد الالتزامات والمصروفات. جاهزة للربط مع الـ Cubit والـ API.';
  static const String quickPurchaseViewText1 = 'تم تسجيل عملية الشراء بنجاح';
  static const String quickPurchaseViewText2 = 'المبلغ المالي للمشتريات';
  static const String quickPurchaseViewText3 = 'الطرف الثاني (المورد) *';
  static const String quickPurchaseViewText4 = 'مورد محدد';
  static const String quickPurchaseViewText5 = 'مورد VIP';
  static const String quickPurchaseViewText6 =
      'اختر المورد من الدليل أو اكتب اسمه...';
  static const String quickPurchaseViewText7 = 'تقسيط المشتريات على دفعات';
  static const String quickPurchaseViewText8 =
      'سداد قيمة البضاعة على دفعات للمورد';
  static const String quickPurchaseViewText9 = 'تقسيط تلقائي (متساوي)';
  static const String quickPurchaseViewText10 = 'تقسيط مخصص (يدوي)';
  static const String quickPurchaseViewText11 = 'عدد الأقساط';
  static const String quickPurchaseViewText12 = 'التكرار';
  static const String quickPurchaseViewText13 = 'أسبوعي';
  static const String quickPurchaseViewText14 = 'شهري';
  static const String quickPurchaseViewText15 = 'سنوي';
  static const String quickPurchaseViewText16 = 'تاريخ أول قسط';
  static String quickPurchaseViewText17(
    Object? p1,
    Object? defaultCurrency,
    Object? installmentCount,
  ) => 'قيمة كل قسط: $p1 $defaultCurrency (إجمالي $installmentCount أقساط)';
  static const String quickPurchaseViewText18 = 'الأقساط المخصصة';
  static const String quickPurchaseViewText19 = 'إضافة قسط';
  static const String quickPurchaseViewText20 = 'ملاحظات على العملية (اختياري)';
  static const String quickPurchaseViewText21 =
      'أضف أي تفاصيل أو أرقام فواتير مشتريات...';
  static const String quickPurchaseViewText22 = 'حفظ عملية الشراء';
  static const String quickSaleViewText1 = 'تم تسجيل عملية البيع بنجاح';
  static const String quickSaleViewText2 = 'المبلغ المالي للعملية';
  static const String quickSaleViewText3 = 'الطرف الثاني (العميل) *';
  static const String quickSaleViewText4 = 'عميل محدد';
  static const String quickSaleViewText5 =
      'اختر العميل من الدليل أو اكتب اسمه...';
  static const String quickSaleViewText6 = 'تقسيط العملية على دفعات';
  static const String quickSaleViewText7 = 'جدولة المتبقي على أقساط محددة';
  static const String quickSaleViewText8 =
      'أضف أي تفاصيل أو أرقام فواتير أو شروط إضافية...';
  static const String quickSaleViewText9 = 'حفظ عملية البيع';
  static const String contactPickerBottomSheetText1 = 'تحديد الطرف الثاني';
  static const String contactPickerBottomSheetText2 =
      'اختر من الدليل أو اكتب اسماً يدوياً للعملية';
  static const String contactPickerBottomSheetText3 = 'كتابة اسم الطرف يدوياً';
  static const String contactPickerBottomSheetText4 =
      'للتعاملات السريعة دون حفظ الطرف في الدليل';
  static const String contactPickerBottomSheetText5 =
      'اكتب اسم العميل أو المورد...';
  static const String contactPickerBottomSheetText6 = 'استخدام';
  static const String contactPickerBottomSheetText7 = 'ابحث في دليل الأطراف...';
  static const String contactPickerBottomSheetText8 =
      'لا توجد جهات اتصال مطابقة';
  static const String contactPickerBottomSheetText9 =
      'يمكنك كتابة اسم الطرف يدوياً بالأعلى';
  static const String registerCubitText1 = 'جاري التسجيل';
  static const String registerCubitText2 = 'جاري إنشاء الحساب الخاص بك...';
  static const String registerCubitText3 = 'تعذر إنشاء الحساب';
  static const String registerViewText1 = 'إنشاء حساب جديد';
  static const String registerViewText2 = 'أدخل بياناتك لإنشاء حسابك في ميزان';
  static const String registerViewText3 = 'الاسم الأول';
  static const String registerViewText4 = 'مثال: Ahmed';
  static const String registerViewText5 = 'الاسم الأخير';
  static const String registerViewText6 = 'مثال: Mostafa';
  static const String registerViewText7 = 'لديك حساب بالفعل؟ ';
  static const String registerViewText8 = 'الاسم الأول مطلوب';
  static const String registerViewText9 =
      'يجب أن يبدأ الاسم بحرف كبير (Capital)';
  static const String registerViewText10 =
      'الاسم غير صالح — يقبل أحرف إنجليزية فقط ويبدأ بـ Capital';
  static const String registerViewText11 = 'الاسم الأخير مطلوب';
  static const String registerViewText12 = 'البريد الإلكتروني مطلوب';
  static const String registerViewText13 =
      'يرجى إدخال بريد إلكتروني صالح (مثال: user@gmail.com)';
  static const String registerButtonText1 = 'إنشاء الحساب';
  static const String validationHintCardText1 = 'متطلبات البيانات';
  static const String validationHintCardText2 =
      'البريد الإلكتروني يجب أن يكون بصيغة صحيحة (مثال: user@gmail.com)';
  static const String validationHintCardText3 =
      'الاسم الأول والأخير يجب أن يبدأ بـ حرف كبير (Capital) — مثال: Ahmed';
  static const String validationHintCardText4 =
      'الاسم يقبل أحرف إنجليزية فقط بدون أرقام أو رموز';
  static const String selectUserTypeCubitText1 = 'جاري الحفظ';
  static const String selectUserTypeCubitText2 =
      'جاري حفظ نوع الحساب المختار...';
  static const String selectUserTypeCubitText3 = 'تعذر حفظ البيانات';
  static const String selectUserTypeViewText1 = 'القاهرة، مصر';
  static const String sendOtpCubitText1 = 'جاري المعالجة';
  static const String sendOtpCubitText2 =
      'جاري إرسال رمز التحقق إلى بريدك الإلكتروني...';
  static const String sendOtpCubitText3 = 'تعذر إرسال الرمز';
  static const String sendOtpViewText1 =
      'أدخل بريدك الإلكتروني لإرسال رمز التحقق';
  static const String sendOtpViewText2 = 'العودة إلى إنشاء حساب ؟';
  static const String sendOtpViewText3 =
      'يرجى إدخال بريد إلكتروني صالح (مثال: name@example.com)';
  static const String sendOtpViewText4 = 'تم إرسال رمز التحقق';
  static String sendOtpViewText5(Object? p1) =>
      'تم إرسال رمز التحقق بنجاح إلى بريدك الإلكتروني:\n$p1\n\nيرجى مراجعة صندوق الوارد أو مجلد الرسائل غير المرغوب فيها (Spam).';
  static const String sendOtpViewText6 = 'إدخال رمز التحقق';
  static const String sendOtpViewText7 = 'إغلاق';
  static const String countdownTimerWidgetText1 =
      'يمكنك الآن إعادة إرسال الرمز';
  static const String sendButtonText1 = 'إرسال الرمز ←';
  static const String sendOtpImportantNoticeCardText1 =
      'رمز التحقق سيصل إلى بريدك الإلكتروني وقد يكون في مجلد الرسائل غير المرغوب فيها (Spam) في Gmail. يرجى التحقق من هذا المجلد إذا لم تجد الرسالة في البريد الوارد.';
  static const String splashCubitText1 = 'حدث خطأ، يرجى المحاولة مجدداً';
  static const String emptyStatisticsTransactionsText1 =
      'لا توجد معاملات مسجلة في هذه الفترة';
  static const String emptyStatisticsTransactionsText2 =
      'اختر يوماً أو فترة أخرى لعرض العمليات والتقارير';
  static const String monthYearPickerDialogText1 = 'يناير (1)';
  static const String monthYearPickerDialogText2 = 'فبراير (2)';
  static const String monthYearPickerDialogText3 = 'مارس (3)';
  static const String monthYearPickerDialogText4 = 'أبريل (4)';
  static const String monthYearPickerDialogText5 = 'مايو (5)';
  static const String monthYearPickerDialogText6 = 'يونيو (6)';
  static const String monthYearPickerDialogText7 = 'يوليو (7)';
  static const String monthYearPickerDialogText8 = 'أغسطس (8)';
  static const String monthYearPickerDialogText9 = 'سبتمبر (9)';
  static const String monthYearPickerDialogText10 = 'أكتوبر (10)';
  static const String monthYearPickerDialogText11 = 'نوفمبر (11)';
  static const String monthYearPickerDialogText12 = 'ديسمبر (12)';
  static const String monthYearPickerDialogText13 = 'اختيار شهر محدد';
  static const String monthYearPickerDialogText14 = 'السنة السابقة';
  static const String monthYearPickerDialogText15 = 'السنة التالية';
  static String statisticsSectionsText1(Object? selectedDate) =>
      'تقرير يوم: $selectedDate';
  static String statisticsSectionsText2(Object? p1) => 'تقرير شهر: $p1';
  static const String statisticsSectionsText3 = 'تقرير اليوم الحالي';
  static const String statisticsSectionsText4 = 'التقارير والإحصائيات';
  static const String statisticsSectionsText5 = 'اختيار يوم محدد';
  static const String statisticsSectionsText6 = 'يوم محدد';
  static const String statisticsSectionsText7 = 'شهر محدد';
  static const String statisticsSectionsText8 = 'تغيير اليوم';
  static const String statisticsSectionsText9 = 'تغيير الشهر';
  static String statisticsSectionsText10(Object? p1) => 'بيانات شهر: $p1';
  static const String statisticsSectionsText11 = 'إجمالي التداول';
  static const String statisticsSectionsText12 = 'إجمالي الإيرادات';
  static const String statisticsSectionsText13 = 'إجمالي المصروفات';
  static const String statisticsSectionsText14 = 'فائض ربحي';
  static const String statisticsSectionsText15 = 'عجز مالي';
  static const String statisticsSectionsText16 = 'الصافي';
  static const String statisticsSectionsText17 = 'تحليل هيكل التكاليف';
  static const String statisticsSectionsText18 = 'المبيعات والإيرادات';
  static const String statisticsSectionsText19 = 'المشتريات والمصروفات';
  static const String statisticsSectionsText20 =
      'لا توجد حركات مالية مسجلة لهذه الفترة';
  static String statisticsSectionsText21(Object? length) => '$length معاملة';
  static const String statisticsSectionsText22 = 'الشركاء الأكثر نشاطاً';
  static const String getTransactionByIdCubitText1 = 'جاري حذف العملية...';
  static String transactionByIdViewText1(Object? p1, Object? length) =>
      '$p1 ($length أقساط)';
  static const String transactionByIdViewText2 = 'قيمة القسط';
  static String transactionByIdViewText3(Object? p1) => 'تم السداد في: $p1';
  static const String transactionByIdViewText4 = 'اضغط لتسجيل السداد';
  static const String transactionByIdViewText5 = 'لا توجد أقساط مسجلة';
  static const String transactionByIdViewText6 = 'ملاحظة صوتية مسجلة';
  static const String transactionByIdViewText7 =
      'هل أنت متأكد من رغبتك في حذف هذه المعاملة نهائياً؟ لا يمكن التراجع عن هذا الإجراء.';
  static const String transactionByIdViewText8 = 'معاملة';
  static const String transactionByIdViewText9 = 'مبيعات';
  static const String transactionByIdViewText10 = 'إجمالي قيمة المبيعات';
  static const String transactionByIdViewText11 = 'إجمالي قيمة المشتريات';
  static const String transactionByIdViewText12 = 'المبلغ المحصل';
  static const String transactionByIdViewText13 = 'المبلغ المدفوع';
  static const String transactionByIdViewText14 = 'إجمالي قيمة المعاملة';
  static const String transactionByIdViewText15 = 'اسم المورد';
  static const String transactionByIdViewText16 = 'اسم العميل';
  static const String transactionByIdViewText17 = 'نقدي';
  static const String transactionByIdViewText18 = 'تحويل بنكي';
  static const String transactionByIdViewText19 = 'محفظة إلكترونية';
  static const String transactionByIdViewText20 = 'بطاقة بنكية';
  static const String payInstallmentCubitText1 = 'جاري تسجيل سداد القسط...';
  static const String payInstallmentCubitText2 = 'تعذر تسجيل السداد';
  static const String payInstallmentSheetText1 = 'المورد';
  static const String payInstallmentSheetText2 = 'العميل';
  static const String payInstallmentSheetText3 = 'سداد مبكر للقسط';
  static const String payInstallmentSheetText4 = 'أيام';
  static const String payInstallmentSheetText5 = 'تراجع';
  static const String payInstallmentSheetText6 = 'نعم، سداد الآن';
  static const String payInstallmentSheetText7 = 'تم تسجيل سداد القسط بنجاح';
  static const String payInstallmentSheetText8 = 'تأكيد سداد القسط';
  static const String payInstallmentSheetText9 =
      'يرجى مراجعة تفاصيل القسط قبل تأكيد عملية السداد';
  static const String payInstallmentSheetText10 = 'رقم الدفعة';
  static String payInstallmentSheetText11(
    Object? installmentNumber,
    Object? totalInstallments,
  ) => 'قسط $installmentNumber من $totalInstallments';
  static String payInstallmentSheetText12(Object? installmentNumber) =>
      'قسط $installmentNumber';
  static String payInstallmentSheetText13(Object? totalInstallments) =>
      'قسط من $totalInstallments';
  static const String payInstallmentSheetText14 = 'قسط مستحق';
  static const String payInstallmentSheetText15 = 'مبلغ القسط المستحق';
  static String payInstallmentSheetText16(Object? p1) => '$p1 ج.م';
  static const String payInstallmentSheetText17 = 'تاريخ السداد الفعلي';
  static const String payInstallmentSheetText18 = 'تلقائياً الآن';
  static const String payInstallmentSheetText19 = 'تأكيد السداد';
  static const String payInstallmentSheetText20 = 'إلغاء والعودة للدفتر';
  static const String transactionFormCubitText1 =
      'يجب تحديد عميل/مورد أو كتابة اسم الطرف';
  static const String transactionFormCubitText2 =
      'عدد الأقساط يجب أن يكون أكبر من صفر';
  static const String transactionFormCubitText3 =
      'يجب إضافة أقساط مخصصة على الأقل قسط واحد';
  static const String transactionFormCubitText4 = 'تعذر إنشاء العملية';
  static const String transactionFormCubitText5 = 'جاري تسجيل العملية...';
  static const String transactionsViewText1 = 'تسجيل عملية مالية جديدة';
  static const String transactionsViewText2 =
      'اختر نوع العملية التي تريد توثيقها في ميزان';
  static const String transactionsViewText3 = 'عملية بيع جديدة';
  static const String transactionsViewText4 =
      'تسجيل فاتورة مبيعات لعميل (كاش أو تقسيط)';
  static const String transactionsViewText5 = 'عملية شراء جديدة';
  static const String transactionsViewText6 =
      'تسجيل فاتورة مشتريات من مورد (كاش أو تقسيط)';
  static const String transactionCardItemText1 = 'عميل نقدي';
  static const String transactionsEmptySliverText1 =
      'لا توجد نتائج مطابقة لبحثك';
  static const String transactionsEmptySliverText2 =
      'تأكد من كتابة الاسم أو رقم المعاملة بشكل صحيح';
  static const String createVoiceNoteCubitText1 =
      'ملف التسجيل الصوتي غير موجود';
  static const String createVoiceNoteCubitText2 =
      'يجب تحديد الطرف الثاني أو كتابة اسمه';
  static const String createVoiceNoteCubitText3 = 'تعذر حفظ الملاحظة الصوتية';
  static const String createVoiceNoteCubitText4 =
      'جاري رفع الملاحظة الصوتية...';
  static const String createVoiceNoteViewText1 =
      'يرجى منح إذن الميكروفون لتسجيل الملاحظة الصوتية';
  static const String createVoiceNoteViewText2 =
      'يرجى تسجيل الصوت أولاً قبل حفظ الملاحظة';
  static const String createVoiceNoteViewText3 =
      'يرجى اختيار الطرف الثاني أو كتابة اسمه';
  static const String createVoiceNoteViewText4 =
      'تحدث بوضوح واذكر المبلغ والطرف ونوع المعاملة';
  static const String createVoiceNoteViewText5 = 'التسجيل جاهز للحفظ';
  static const String createVoiceNoteViewText6 = 'ملف صوتي (.m4a)';
  static const String createVoiceNoteViewText7 = 'تحصيل قسط';
  static const String createVoiceNoteViewText8 = 'سداد قسط';
  static const String createVoiceNoteViewText9 = 'مسح';
  static const String createVoiceNoteViewText10 = 'طرف مجهول';
  static const String createVoiceNoteViewText11 =
      'اضغط لاختيار الطرف الثاني أو كتابة اسمه...';
  static const String getVoiceNoteByIdCubitText1 =
      'جاري تحميل المذكرة الصوتية...';
  static const String getVoiceNoteByIdCubitText2 = 'تعذر تحميل المذكرة الصوتية';
  static const String getVoiceNoteByIdCubitText3 =
      'جاري حذف العملية الصوتيه...';
  static const String getVoiceNoteByIdViewText1 =
      'لا يوجد ملف صوتي لهذه الملاحظة';
  static const String getVoiceNoteByIdViewText2 =
      'تعذّر تشغيل الملف الصوتي (الملف غير متاح على السيرفر حالياً)';
  static const String getVoiceNoteByIdViewText3 =
      'هل أنت متأكد من رغبتك في حذف هذه الملاحظة الصوتية نهائياً؟ لا يمكن التراجع عن هذا الإجراء.';
  static String getVoiceNoteByIdViewText4(Object? p1) => 'ملاحظة صوتية #$p1';
  static const String getVoiceNoteByIdViewText5 = 'معلومات الملاحظة';
  static const String getVoiceNoteByIdViewText6 = 'طرف ثانٍ غير محدد';
  static const String getVoiceNoteByIdViewText7 = 'تاريخ التسجيل';
  static const String getVoiceNoteCubitText1 = 'جاري جلب المذكرات الصوتية...';
  static const String getVoiceNoteCubitText2 = 'تعذر تحميل المذكرات الصوتية';
  static const String getVoiceNoteCubitText3 = 'لا توجد مذكرات صوتية بعد';
  static const String getVoiceNoteViewText1 =
      'ابحث بالطرف أو الملاحظة أو المبلغ...';
  static const String getVoiceNoteViewText2 = 'تسجيل ملاحظة';

  // ── auto-extracted by mizan_refactor ──
  static String payInstallmentSheetText21(
    Object? daysRemaining,
    Object? p2,
    Object? p3,
  ) =>
      'موعد استحقاق هذا القسط بعد $daysRemaining $p2 ($p3).\n\nهل أنت متأكد من رغبتك في سداد القسط الآن قبل موعد الاستحقاق؟';

  // ── RaaS v2: فريق الوكلاء، الدفتر، العرض الحي، الصوت ──
  static const String raasTeamTitle = 'فريق الوكلاء';
  static const String raasTeamCardHint = 'خمسة وكلاء بيشتغلوا معاك وانت نايم';
  static const String raasTeamAgents = 'الوكلاء';
  static const String raasMorningReport = 'التقرير الصباحي';
  static const String raasWeeklyValue = 'إثبات القيمة الأسبوعي';
  static const String raasReportEmpty = 'لسه مفيش بيانات — هتظهر أول ما الفريق يشتغل.';
  static const String raasModeTitle = 'وضع التشغيل';
  static const String raasModeAssistant = 'مساعد';
  static const String raasModeAutopilot = 'طيار آلي';
  static const String raasModeAssistantHint =
      'الفريق يقترح وانت تأكد قبل أي تنفيذ.';
  static const String raasModeAutopilotHint =
      'الفريق ينفذ لوحده جوه الحدود اللي تحددها، وبراها يطلب تأكيدك.';
  static String raasLimitsSummary(Object? perAction, Object? perDay) =>
      'الحدود الحالية: لحد $perAction جنيه في العملية، و$perDay جنيه في اليوم.';
  static const String raasLimitsEdit = 'عدّل الحدود';
  static const String raasLimitsTitle = 'حدود الطيار الآلي';
  static const String raasLimitsHint =
      'أي عملية تعدي الحدود دي هتقف وتطلب تأكيدك قبل التنفيذ.';
  static const String raasLimitPerAction = 'أقصى مبلغ في العملية (جنيه)';
  static const String raasLimitPerDay = 'أقصى مبلغ في اليوم (جنيه)';
  static const String raasLimitConfirmAbove = 'اطلب تأكيدي فوق الحدود';
  static const String raasSave = 'حفظ';
  static const String raasAgentWorking = 'بيشتغل';
  static const String raasAgentIdle = 'في الانتظار';
  static const String raasAgentError = 'في مشكلة';

  static const String raasLedgerCardTitle = 'صوّر دفترك الورقي';
  static const String raasLedgerCardHint =
      'صوّر صفحة الدفتر وهنقراها وتراجعها قبل أي تسجيل';
  static const String raasLedgerTitle = 'الدفتر اللي بيتصوّر';
  static const String raasLedgerHint =
      'صوّر صفحة الدفتر أو اختار صورة، وهنطلع السطور عشان تراجعها وتصححها. مفيش حاجة بتتسجل من غير تأكيدك.';
  static const String raasLedgerCamera = 'صوّر بالكاميرا';
  static const String raasLedgerGallery = 'اختار من المعرض';
  static const String raasLedgerScanning = 'بنقرأ الدفتر…';
  static const String raasLedgerNoLines =
      'مقدرناش نقرأ سطور من الصورة دي — جرّب صورة أوضح وإضاءة أحسن.';
  static const String raasLedgerReviewTitle = 'راجع وصحّح';
  static String raasLedgerReviewSummary(
    Object? count,
    Object? total,
    Object? low,
  ) => '$count سطر بإجمالي $total جنيه — $low سطر محتاج تركيز (ثقة قليلة).';
  static const String raasLedgerConfirmReview =
      'راجعت كل السطور وهي صحيحة';
  static const String raasLedgerRegisterAll = 'سجّل الكل';
  static const String raasLedgerRegistering = 'بنسجّل…';
  static const String raasLedgerRegisterLocked =
      'زرار التسجيل مقفول لحد ما تأكد إنك راجعت السطور.';
  static const String raasLedgerResultsTitle = 'نتيجة التسجيل';
  static const String raasLedgerLineDone = 'اتسجل بنجاح';
  static const String raasLedgerNote = 'من دفتر ورقي مصوّر';
  static const String raasLedgerNoName = 'اسم ناقص';
  static String raasLedgerInstallments(Object? count) => '$count قسط';
  static const String raasLedgerOverdue = 'متأخر';
  static String raasLedgerLowConfidence(Object? percent) =>
      'ثقة القراءة $percent٪ — راجعه كويس';
  static const String raasLedgerEdit = 'تعديل';
  static const String raasLedgerDelete = 'حذف';
  static const String raasLedgerEditTitle = 'صحّح السطر';
  static const String raasLedgerPhone = 'رقم التليفون';
  static const String raasLedgerAmount = 'إجمالي المبلغ (جنيه)';
  static const String raasLedgerCount = 'عدد الأقساط';
  static const String raasLedgerNoteLabel = 'ملاحظة';

  static const String raasLiveTitle = 'يا ميزان بيشتغل قدامك';
  static const String raasLiveDismiss = 'إخفاء العرض';
  static const String raasLiveConfirmHint =
      'راجع الخطوات — التنفيذ المالي مش هيحصل إلا بتأكيدك.';
  static const String raasLiveConfirm = 'أكّد التنفيذ';
  static const String raasLiveCancelAction = 'إلغاء العملية';
  static const String raasLivePauseEdit = 'إيقاف مؤقت للتعديل';
  static const String raasLiveResume = 'كمّل';
  static const String raasLiveCustomerName = 'اسم العميل';
  static const String raasLiveAmount = 'المبلغ (جنيه)';

  static const String raasSettingsTitle = 'إعدادات الصوت والوكلاء';
  static const String raasFloatingTitle = 'الأيقونة العائمة';
  static const String raasFloatingToggle = 'أيقونة يا ميزان فوق أي شاشة';
  static const String raasFloatingHint =
      'دوسة واحدة تفتح المساعد في وضع الاستماع. اسحبها لأي مكان، ودوسة طويلة تخفيها.';
  static const String raasFloatingNeedsPermission =
      'محتاجة سماح «العرض فوق التطبيقات» من إعدادات النظام الأول.';
  static const String raasFloatingGrant = 'افتح شاشة السماح';
  static const String raasFloatingAndroidOnly =
      'متاحة على أندرويد بس — iOS مش بيسمح بأيقونات فوق التطبيقات.';
  static const String raasFloatingLimits =
      'ملحوظة: بعض الموبايلات بتقفل الخدمة في الخلفية، والأيقونة ممكن تحتاج تشغيل تاني بعد إعادة تشغيل الموبايل.';
  static const String raasSpokenTitle = 'التنبيهات الناطقة';
  static const String raasSpokenToggle = 'انطق التنبيهات المستعجلة';
  static const String raasSpokenHint =
      'والتطبيق مفتوح هتسمعها فوراً؛ ولو مقفول هتتنطق أول ما ترجع للتطبيق.';
  static const String raasHideAmounts = 'إخفاء المبالغ من النطق';
  static const String raasHideAmountsHint =
      'عشان محدش حواليك يعرف أرقام عملائك.';
  static const String raasSpokenTest = 'جرّب تنبيه ناطق';
  static const String raasVoiceTitle = 'صوت يا ميزان';
  static const String raasVoiceHint =
      'بنستخدم صوت الموبايل لو العربي شغال، ولو مش شغال بنستخدم صوت السيرفر تلقائياً.';
  static const String raasVoiceTest = 'جرّب الصوت';
  static const String raasVoiceTesting = 'بنجرّب الصوت…';
  static const String raasVoiceDeviceOk = 'الصوت شغال بصوت الموبايل.';
  static const String raasVoiceServerOk =
      'صوت الموبايل العربي مش شغال، فاستخدمنا صوت السيرفر — شغال تمام.';
  static const String raasVoiceFailed =
      'الصوت مش شغال دلوقتي — اتأكد من النت وجرّب تاني.';
  static const String raasContinuousVoice = 'محادثة صوتية مستمرة';
  static const String raasInterruptVoice = 'قاطع';
  static const String raasSpeakReplies = 'انطق الردود';

  // ── RaaS v2: تعريف أول تشغيل، جدول الدفتر، ربط تيليجرام العميل ──
  static const String raasOnboardingSkip = 'تخطي';
  static const String raasOnboardingNext = 'اللي بعده';
  static const String raasOnboardingStart = 'يلا بينا';
  static const String raasOnboardingReplay = 'شوف التعريف من الأول';
  static const String raasOnboardingReplayHint =
      'شرح سريع للفريق والأيقونة العائمة والدفتر وتيليجرام والصوت.';
  static const String raasOnbTeamTitle = 'فريق وكلاء بيشتغل معاك';
  static const String raasOnbTeamBody =
      'مدير وتحصيل ومبيعات وخدمة عملاء ومحاسب — بيشتغلوا وانت نايم، وانت اللي بتأكد قبل أي تنفيذ مالي.';
  static const String raasOnbFloatingTitle = 'أيقونة يا ميزان العائمة';
  static const String raasOnbFloatingBody =
      'أيقونة صغيرة فوق أي شاشة تكلم منها المساعد من غير ما تفتح التطبيق. تقدر تشغّلها أو تقفلها من الإعدادات في أي وقت.';
  static const String raasOnbLedgerTitle = 'صوّر دفترك الورقي';
  static const String raasOnbLedgerBody =
      'صوّر صفحة الكشكول وهنقرأ السطور في جدول تراجعه وتصححه، ومفيش حاجة بتتسجل غير بعد تأكيدك.';
  static const String raasOnbTelegramTitle = 'متابعة العميل على تيليجرام';
  static const String raasOnbTelegramBody =
      'اربط العميل مرة واحدة بلينك أو QR يدوس Start، وبعدها توصله تذكيرات الأقساط. مفيش إرسال من غير رقم صحيح وربط وموافقة.';
  static const String raasOnbVoiceTitle = 'كلم يا ميزان بصوتك';
  static const String raasOnbVoiceBody =
      'اطلب كذا حاجة في جملة واحدة وهيتنفذوا قدامك خطوة خطوة، والتنبيهات المستعجلة ممكن تتنطق بصوت واضح.';

  static const String raasLedgerColCustomer = 'العميل';
  static const String raasLedgerColOperation = 'العملية ونوعها';
  static const String raasLedgerColPhone = 'رقم التليفون';
  static const String raasLedgerColAmount = 'المبلغ';
  static const String raasLedgerColInstallments = 'الأقساط والاستحقاق';
  static const String raasLedgerMissingCell = 'ناقص — كمّله';
  static const String raasLedgerNoPhone = 'من غير رقم';
  static const String raasLedgerNoFollowUp = 'المتابعة مقفولة';
  static const String raasLedgerFollowUpOn = 'متابعة مفعّلة';
  static const String raasLedgerDueOn = 'الاستحقاق';
  static const String raasLedgerCompleteFirst =
      'فيه سطور ناقصة أو مشكوك فيها مميزة تحت — كمّلها وصحّحها الأول، والتسجيل هيفتح بعد تأكيد المراجعة.';
  static String raasLedgerInvalidSummary(Object? count) =>
      '$count سطر محتاج يتكمّل قبل التسجيل.';
  static const String raasLedgerTypeLabel = 'نوع العملية';
  static const String raasLedgerTypeHint = 'اختار بيع أو شراء';
  static const String raasLedgerFollowUpToggle = 'ابعت للعميل متابعة وتذكير';
  static const String raasLedgerFollowUpHint =
      'لو مفعّلة لازم رقم موبايل مصري صحيح عشان المتابعة توصله.';
  static const String raasLedgerDueDateLabel = 'تاريخ الاستحقاق';
  static const String raasLedgerFixErrors =
      'صحّح اللي مميز بالأحمر الأول وبعدين احفظ.';

  static const String raasTelegramLinkButton = 'اربط تيليجرام العميل';
  static const String raasTelegramTitle = 'ربط تيليجرام العميل';
  static const String raasTelegramHint =
      'ابعت اللينك للعميل أو خلّيه يصوّر الـ QR، ولازم يدوس Start مرة واحدة عشان الربط يكمّل.';
  static const String raasTelegramNoSendRule =
      'مفيش أي إرسال للعميل من غير رقم موبايل صحيح وربط كامل وموافقة منه.';
  static const String raasTelegramGenerate = 'اعمل لينك الربط';
  static const String raasTelegramRegenerate = 'اعمل لينك جديد';
  static const String raasTelegramCopy = 'انسخ اللينك';
  static const String raasTelegramCopied = 'اللينك اتنسخ — ابعته للعميل.';
  static const String raasTelegramRefreshStatus = 'حدّث حالة الربط';
  static const String raasTelegramChecking = 'بنراجع حالة الربط…';
  static const String raasTelegramLinked = 'مربوط';
  static const String raasTelegramNotLinked = 'لسه مش مربوط';
  static const String raasTelegramConsentYes = 'الموافقة موجودة';
  static const String raasTelegramConsentNo = 'لسه مفيش موافقة';
  static const String raasTelegramPhoneOk = 'الرقم صحيح';
  static const String raasTelegramPhoneBad = 'الرقم مش صحيح — صحّحه من بيانات العميل';
  static const String raasTelegramReady =
      'جاهز: المتابعة والتذكيرات هتوصله على تيليجرام.';
  static const String raasTelegramNotReady =
      'لسه مش جاهز للإرسال — كمّل الربط والموافقة والرقم الصحيح.';
  static String raasTelegramExpires(Object? when) =>
      'اللينك صالح لحد $when — لو انتهى اعمل لينك جديد.';
  static const String raasTelegramUnavailable =
      'خدمة ربط تيليجرام لسه مش متفعّلة على السيرفر — جرّب تاني بعد ما تتفعّل.';
  static const String raasTelegramRevoke = 'إلغاء الربط والموافقة';
  static const String raasTelegramRevokeTitle = 'إلغاء ربط تيليجرام؟';
  static const String raasTelegramRevokeBody =
      'هيتوقف إرسال التذكيرات للعميل على تيليجرام لحد ما يربط من جديد ويدوس Start.';
  static const String raasTelegramRevokeConfirm = 'أيوه، إلغاء الربط';
  static const String raasTelegramRevoked =
      'اتلغى الربط والموافقة — مفيش تذكيرات هتتبعت للعميل لحد ما يربط من جديد.';
  static const String raasTelegramNoContact =
      'العميل ده ملوش رقم تعريف لسه — احفظه الأول وبعدين اربطه.';
}
