/// بناء نصوص الإشعارات المحلية — Dart نقي قابل للاختبار.
///
/// القاعدة الموحدة لكل إشعار بيتبني على الموبايل:
/// - العنوان = الفعل/الحالة + اسم العميل + المبلغ عند وجوده.
/// - المتن = ليه دلوقتي + سياق + خطوة جاية واحدة.
/// - مصرية بسيطة، المبالغ بفواصل آلاف + «جنيه»، ومن غير تواريخ ISO.
///
/// النص اللي جاي جاهز من الباك إند بيعدي كما هو؛ هنا بنبني بس
/// النصوص المحلية والبدائل (fallback) لما الباك إند ما يبعتش نص.
class NotificationTextBuilder {
  NotificationTextBuilder._();

  /// عنوان بديل لما الإشعار يوصل من غير عنوان من الباك إند.
  static const String fallbackTitle = 'عندك تنبيه جديد من ميزان';

  /// متن بديل لما الإشعار يوصل من غير عنوان ولا متن.
  static const String fallbackBody =
      'افتح ميزان عشان تشوف التفاصيل وتاخد الخطوة الجاية.';

  /// تنسيق مبلغ بفواصل آلاف، وكسور بس عند الحاجة: 12500 ← 12,500
  static String formatAmount(double amount) {
    final bool negative = amount < 0;
    final List<String> parts = amount.abs().toStringAsFixed(2).split('.');
    final String intPart = parts[0];
    final StringBuffer grouped = StringBuffer();
    for (int i = 0; i < intPart.length; i++) {
      if (i > 0 && (intPart.length - i) % 3 == 0) grouped.write(',');
      grouped.write(intPart[i]);
    }
    String fraction = parts[1];
    if (fraction == '00') {
      fraction = '';
    } else if (fraction.endsWith('0')) {
      fraction = fraction.substring(0, 1);
    }
    final String sign = negative ? '-' : '';
    final String fractionLabel = fraction.isEmpty ? '' : '.$fraction';
    return '$sign$grouped$fractionLabel';
  }

  /// مبلغ بعملته: 2,500 جنيه
  static String amountWithCurrency(double amount) =>
      '${formatAmount(amount)} جنيه';

  /// عدد أيام بصيغة عربية سليمة: يوم / يومين / 3 أيام / 11 يوم
  static String daysLabel(int days) {
    if (days == 1) return 'يوم';
    if (days == 2) return 'يومين';
    if (days >= 3 && days <= 10) return '$days أيام';
    return '$days يوم';
  }

  /// اسم مزود التحويل بالعربي لعرضه في الإشعار.
  static String providerLabel(String provider) {
    return switch (provider) {
      'VodafoneCash' => 'فودافون كاش',
      'InstaPay' => 'إنستاباي',
      'OrangeCash' => 'أورانج كاش',
      'EtisalatCash' => 'اتصالات كاش',
      'Bank' => 'البنك',
      'Fawry' => 'فوري',
      _ => provider,
    };
  }

  /// نص إشعار «عملية وصلت» المحلي (التطبيق شغال والمستخدم مفعّل
  /// الالتقاط بنفسه، فالمبلغ والاسم بيظهروا هنا بس؛ إشعار الخلفية
  /// في Kotlin من غير تفاصيل لأسباب خصوصية).
  static ({String title, String body}) importedPayment({
    required double amount,
    required String provider,
    String? senderName,
    String direction = 'Incoming',
  }) {
    final String amountLabel = amountWithCurrency(amount);
    final String providerName = providerLabel(provider);
    final String name = senderName?.trim() ?? '';
    final bool incoming = direction.toLowerCase() != 'outgoing';

    if (incoming) {
      final String title = name.isEmpty
          ? 'وصل تحويل: $amountLabel'
          : 'وصل تحويل من $name: $amountLabel';
      return (
        title: title,
        body:
            'التحويل وصل على $providerName ولسه ما اتسجلش في ميزان. '
            'افتح «عمليات وصلت» عشان تراجعه وتأكد تسجيله.',
      );
    }
    return (
      title: 'طلع تحويل: $amountLabel',
      body:
          'التحويل طلع من $providerName ولسه ما اتسجلش في ميزان. '
          'افتح «عمليات وصلت» عشان تراجعه وتأكد تسجيله.',
    );
  }

  /// تجهيز عنوان/متن إشعار جاي من الباك إند للعرض المحلي:
  /// النص الجاهز بيعدي كما هو، والبديل بيتحط بس عند غيابه.
  static ({String title, String body}) resolveBackendText({
    String? title,
    String? body,
  }) {
    final String cleanTitle = title?.trim() ?? '';
    final String cleanBody = body?.trim() ?? '';
    if (cleanTitle.isEmpty && cleanBody.isEmpty) {
      return (title: fallbackTitle, body: fallbackBody);
    }
    return (
      title: cleanTitle.isEmpty ? fallbackTitle : cleanTitle,
      body: cleanBody,
    );
  }

  /// رسالة واتساب بديلة بتتبني محلياً بس لو الباك إند ما بعتش
  /// نص الرسالة الجاهز (messageText فاضي) — الأصل دايماً نص الباك إند.
  static String whatsAppReminderFallback({
    required String contactName,
    required double amount,
    required int daysOverdue,
    DateTime? dueDate,
    DateTime? now,
  }) {
    final String name = contactName.trim();
    final String greeting = name.isEmpty ? 'أهلاً بيك،' : 'أهلاً $name،';

    final DateTime today = now ?? DateTime.now();
    final int? daysUntilDue = dueDate == null
        ? null
        : DateTime(
            dueDate.year,
            dueDate.month,
            dueDate.day,
          ).difference(DateTime(today.year, today.month, today.day)).inDays;

    final bool overdue = daysOverdue > 0 || (daysUntilDue ?? 0) < 0;
    final String duePhrase;
    if (daysOverdue > 0) {
      duePhrase = 'متأخر ${daysLabel(daysOverdue)}';
    } else if (daysUntilDue == null || daysUntilDue == 0) {
      duePhrase = 'مستحق النهاردة';
    } else if (daysUntilDue == 1) {
      duePhrase = 'مستحق بكرة';
    } else if (daysUntilDue > 1 && dueDate != null) {
      duePhrase =
          'مستحق يوم ${dueDate.day}/${dueDate.month}/${dueDate.year}';
    } else {
      duePhrase = 'متأخر ${daysLabel(-(daysUntilDue ?? 0))}';
    }

    final String installmentPhrase = amount > 0
        ? 'قسطك ${amountWithCurrency(amount)} $duePhrase'
        : 'قسطك $duePhrase';
    final String nextStep = overdue
        ? 'لو دفعت خلاص، ابعتلنا تأكيد الدفع عشان نسجله، '
              'ولو لسه، ياريت تدفعه في أقرب وقت.'
        : 'لو دفعت خلاص، ابعتلنا تأكيد الدفع عشان نسجله.';

    return '$greeting بنفكرك إن $installmentPhrase. $nextStep شكراً ليك.';
  }
}
