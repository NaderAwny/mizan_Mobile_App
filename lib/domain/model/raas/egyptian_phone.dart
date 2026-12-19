/// منطق رقم الموبايل المصري النقي — بيستخدم في مراجعة الدفتر وربط
/// تيليجرام العميل: مفيش متابعة/إرسال لرقم مش صحيح.
library;

/// بيحوّل الأرقام العربية (٠١٢…) والفارسية (۰۱۲…) لإنجليزية،
/// وبيشيل المسافات والشرطات والأقواس، وبيوحّد كود الدولة
/// (+20 / 0020 / 20) لصيغة محلية تبدأ بـ 01.
String normalizeEgyptianPhone(String raw) {
  final StringBuffer buffer = StringBuffer();
  for (final int unit in raw.trim().codeUnits) {
    if (unit >= 0x0660 && unit <= 0x0669) {
      buffer.writeCharCode(0x30 + unit - 0x0660); // ٠-٩
    } else if (unit >= 0x06F0 && unit <= 0x06F9) {
      buffer.writeCharCode(0x30 + unit - 0x06F0); // ۰-۹
    } else {
      buffer.writeCharCode(unit);
    }
  }
  String digits = buffer.toString().replaceAll(RegExp(r'[\s\-()]'), '');
  if (digits.startsWith('+20')) {
    digits = '0${digits.substring(3)}';
  } else if (digits.startsWith('0020')) {
    digits = '0${digits.substring(4)}';
  } else if (digits.startsWith('20') && digits.length == 12) {
    digits = '0${digits.substring(2)}';
  }
  return digits;
}

/// رقم موبايل مصري صحيح: 11 رقم، يبدأ 010/011/012/015.
bool isValidEgyptianMobile(String raw) {
  final String phone = normalizeEgyptianPhone(raw);
  return RegExp(r'^01[0125]\d{8}$').hasMatch(phone);
}
