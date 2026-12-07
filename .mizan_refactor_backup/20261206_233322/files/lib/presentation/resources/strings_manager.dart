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
}
