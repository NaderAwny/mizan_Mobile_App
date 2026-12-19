/// منطق صوت نقي (من غير plugins) — قابل للاختبار لوحده.

enum VoiceEngine { device, server, none }

/// اختيار محرك النطق: صوت الجهاز الأول (مجاني وفوري)، ولو الجهاز معندوش
/// عربي شغال (زي أجهزة سامسونج اللي صوتها العربي بايظ) نروح لصوت السيرفر.
VoiceEngine chooseVoiceEngine({
  required bool deviceArabicAvailable,
  required bool deviceFailedBefore,
  bool forceServer = false,
}) {
  if (forceServer) return VoiceEngine.server;
  if (deviceArabicAvailable && !deviceFailedBefore) return VoiceEngine.device;
  return VoiceEngine.server;
}

/// تقسيم الرد لجمل عشان تنطق تباعاً أول ما توصل، من غير انتظار الرد كله.
/// بيتعامل مع علامات الترقيم العربية والإنجليزية والسطور الجديدة.
List<String> splitIntoSentences(String text) {
  final String clean = text.trim();
  if (clean.isEmpty) return const <String>[];
  final RegExp boundary = RegExp(r'(?<=[.!؟?…])\s+|\n+');
  return clean
      .split(boundary)
      .map((String s) => s.trim())
      .where((String s) => s.isNotEmpty)
      .toList(growable: false);
}

/// إخفاء المبالغ من نص التنبيه المنطوق (افتراضياً مفعّل للخصوصية):
/// «قسط أحمد 1,500 جنيه متأخر» ← «قسط أحمد مبلغ مستحق متأخر».
String hideAmountsForSpeech(String text) {
  String result = text;
  // أرقام (عربية/إنجليزية) متبوعة بعملة أو واقفة لوحدها كمبلغ.
  result = result.replaceAll(
    RegExp(r'[0-9٠-٩][0-9٠-٩,٬.]*(?:\s*(?:جنيه|ج\.م|EGP|ج))?'),
    'مبلغ مستحق',
  );
  result = result.replaceAll(RegExp(r'\s+'), ' ').trim();
  return result;
}

/// هل التنبيه ده «مستعجل» ويستاهل نطق؟ من بيانات FCM أو كلمات العنوان/النص.
bool isUrgentNotification({
  required String title,
  required String body,
  Map<String, dynamic> data = const <String, dynamic>{},
}) {
  final Object? urgent = data['urgent'];
  if (urgent == true || urgent?.toString().toLowerCase() == 'true') {
    return true;
  }
  final String priority = data['priority']?.toString().toLowerCase() ?? '';
  if (priority == 'high' || priority == 'urgent') return true;
  final String haystack = '$title $body';
  const List<String> keywords = <String>[
    'مستعجل',
    'متأخر',
    'استحقاق اليوم',
    'مستحق النهاردة',
    'مستحق اليوم',
    'فات موعده',
  ];
  return keywords.any(haystack.contains);
}

/// التأكد إن بايتات السيرفر WAV فعلاً قبل تشغيلها (RIFF....WAVE).
bool isWavBytes(List<int> bytes) {
  if (bytes.length < 12) return false;
  return bytes[0] == 0x52 && // R
      bytes[1] == 0x49 && // I
      bytes[2] == 0x46 && // F
      bytes[3] == 0x46 && // F
      bytes[8] == 0x57 && // W
      bytes[9] == 0x41 && // A
      bytes[10] == 0x56 && // V
      bytes[11] == 0x45; // E
}
