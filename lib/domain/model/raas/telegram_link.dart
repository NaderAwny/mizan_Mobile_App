import 'package:mizan/domain/model/raas/egyptian_phone.dart';

/// حالة ربط تيليجرام عميل واحد.
/// العقد الفعلي في الباك إند (CollectionRemindersController):
/// POST   /api/team/collections/contacts/{contactId}/telegram-link
///        → data{deepLink, qrPayload, expiresAt, instructions, ...}
/// GET    /api/team/collections/contacts/{contactId}/telegram-link
///        → data{hasValidPhone, isTelegramLinked, consentActive,
///               canSendTelegram, canSendEmail, blockReasons, ...}
/// DELETE نفس المسار → نفس شكل حالة GET بعد الإلغاء.
/// القراءة مرنة بحدود: المفاتيح الفعلية أولاً، وبعدها بدائل شائعة
/// (linked/consent/phoneValid) عشان اختلاف بسيط ما يكسرش الشاشة.
class TelegramLinkStatus {
  final bool linked;
  final bool consent;
  final bool phoneValid;
  final String? deepLink;

  /// اللي بيترسم QR زي ما هو (الباك إند بيبعته = الـ deep link).
  final String? qrPayload;
  final DateTime? expiresAt;

  /// تعليمات الباك إند للعميل (يدوس Start…) لو بعتها.
  final String? instructions;

  /// حكم السيرفر الصريح على الإرسال؛ null = ما بعتوش (رد إنشاء لينك)
  /// فبنحسبها محلياً من الربط والموافقة وصحة الرقم.
  final bool? serverCanSendTelegram;
  final bool canSendEmail;

  /// أكواد أسباب المنع من السيرفر (ممكن تبقى موجودة حتى لو قناة
  /// تانية جاهزة) — للتشخيص، مش بتتعرض خام للمستخدم.
  final List<String> blockReasons;

  /// الرد ده جاي من GET/DELETE (حالة كاملة) مش من إنشاء لينك، فحقوله
  /// حاسمة: الإلغاء مثلاً لازم يصفّر الربط والموافقة مش يندمج بـ OR.
  final bool fromStatusResponse;

  const TelegramLinkStatus({
    this.linked = false,
    this.consent = false,
    this.phoneValid = false,
    this.deepLink,
    this.qrPayload,
    this.expiresAt,
    this.instructions,
    this.serverCanSendTelegram,
    this.canSendEmail = false,
    this.blockReasons = const <String>[],
    this.fromStatusResponse = false,
  });

  /// قاعدة الإرسال الصارمة: رقم صحيح + ربط كامل + موافقة، وحكم
  /// السيرفر (canSendTelegram) بيغطي فوقها أسباب زي منع التواصل أو
  /// تيليجرام مقفول على السيرفر. غير كده مفيش أي رسالة تتبعت للعميل.
  bool get canSend =>
      serverCanSendTelegram ?? (linked && consent && phoneValid);

  String? get qrData {
    final String? qr = qrPayload?.trim();
    if (qr != null && qr.isNotEmpty) return qr;
    final String? link = deepLink?.trim();
    return (link == null || link.isEmpty) ? null : link;
  }

  bool get hasUsableLink => qrData != null && !linkExpired;

  bool get linkExpired =>
      expiresAt != null && DateTime.now().isAfter(expiresAt!);

  TelegramLinkStatus copyWith({
    bool? linked,
    bool? consent,
    bool? phoneValid,
    String? deepLink,
    String? qrPayload,
    DateTime? expiresAt,
    String? instructions,
    bool? serverCanSendTelegram,
    bool? canSendEmail,
    List<String>? blockReasons,
    bool? fromStatusResponse,
  }) {
    return TelegramLinkStatus(
      linked: linked ?? this.linked,
      consent: consent ?? this.consent,
      phoneValid: phoneValid ?? this.phoneValid,
      deepLink: deepLink ?? this.deepLink,
      qrPayload: qrPayload ?? this.qrPayload,
      expiresAt: expiresAt ?? this.expiresAt,
      instructions: instructions ?? this.instructions,
      serverCanSendTelegram:
          serverCanSendTelegram ?? this.serverCanSendTelegram,
      canSendEmail: canSendEmail ?? this.canSendEmail,
      blockReasons: blockReasons ?? this.blockReasons,
      fromStatusResponse: fromStatusResponse ?? this.fromStatusResponse,
    );
  }

  /// دمج رد جديد مع حالة معروفة: رد الحالة (GET/DELETE) حاسم في
  /// الربط/الموافقة/الرقم/حكم الإرسال، ورد إنشاء اللينك بيضيف اللينك
  /// والـ QR والتعليمات من غير ما يصفّر اللي نعرفه. صحة الرقم بتتحسب
  /// محلياً لو الباك إند ما بعتهاش (رقم العميل عندنا أصلاً).
  TelegramLinkStatus mergedWith(
    TelegramLinkStatus other, {
    String localPhone = '',
  }) {
    final bool localPhoneValid =
        localPhone.isNotEmpty && isValidEgyptianMobile(localPhone);
    if (other.fromStatusResponse) {
      return TelegramLinkStatus(
        linked: other.linked,
        consent: other.consent,
        // حكم السيرفر على الرقم حاسم هنا (الاحتياطي المحلي اتحسب
        // أصلاً في القراءة لو الحقل غايب).
        phoneValid: other.phoneValid,
        deepLink: other.deepLink ?? deepLink,
        qrPayload: other.qrPayload ?? qrPayload,
        expiresAt: other.expiresAt ?? expiresAt,
        instructions: other.instructions ?? instructions,
        serverCanSendTelegram:
            other.serverCanSendTelegram ?? serverCanSendTelegram,
        canSendEmail: other.canSendEmail,
        blockReasons: other.blockReasons,
        fromStatusResponse: true,
      );
    }
    return TelegramLinkStatus(
      linked: other.linked || linked,
      consent: other.consent || consent,
      phoneValid: other.phoneValid || phoneValid || localPhoneValid,
      deepLink: other.deepLink ?? deepLink,
      qrPayload: other.qrPayload ?? qrPayload,
      expiresAt: other.expiresAt ?? expiresAt,
      instructions: other.instructions ?? instructions,
      serverCanSendTelegram:
          other.serverCanSendTelegram ?? serverCanSendTelegram,
      canSendEmail: other.canSendEmail || canSendEmail,
      blockReasons:
          other.blockReasons.isNotEmpty ? other.blockReasons : blockReasons,
      fromStatusResponse: fromStatusResponse,
    );
  }
}

bool _asBool(Object? v) {
  if (v is bool) return v;
  final String clean = v?.toString().trim().toLowerCase() ?? '';
  return clean == 'true' || clean == '1' || clean == 'yes';
}

String? _asText(Object? v) {
  final String clean = v?.toString().trim() ?? '';
  return clean.isEmpty ? null : clean;
}

Map<String, dynamic> _asMap(Object? v) {
  if (v is Map) {
    return v.map((Object? k, Object? val) =>
        MapEntry<String, dynamic>(k.toString(), val));
  }
  return const <String, dynamic>{};
}

/// بيقرأ رد POST (إنشاء لينك) أو GET/DELETE (حالة) بنفس المرونة،
/// والمفاتيح الفعلية للباك إند ليها الأولوية على البدائل.
TelegramLinkStatus telegramLinkFromJson(
  Map<String, dynamic> json, {
  String localPhone = '',
}) {
  final Map<String, dynamic> data = _asMap(json['data'] ?? json);
  final Object? rawExpiry =
      data['expiresAt'] ?? data['expiry'] ?? data['expires_at'];
  final bool hasPhoneField =
      data.containsKey('hasValidPhone') || data.containsKey('phoneValid');
  final bool phoneValid = hasPhoneField
      ? _asBool(data['hasValidPhone'] ?? data['phoneValid'])
      : (localPhone.isNotEmpty && isValidEgyptianMobile(localPhone));
  final Object? rawBlockReasons = data['blockReasons'];
  return TelegramLinkStatus(
    linked: _asBool(
      data['isTelegramLinked'] ?? data['linked'] ?? data['isLinked'],
    ),
    consent: _asBool(
      data['consentActive'] ??
          data['consent'] ??
          data['hasConsent'] ??
          data['optedIn'],
    ),
    phoneValid: phoneValid,
    deepLink: _asText(
      data['deepLink'] ?? data['link'] ?? data['url'] ?? data['deep_link'],
    ),
    qrPayload: _asText(data['qrPayload'] ?? data['qr_payload']),
    expiresAt:
        rawExpiry == null ? null : DateTime.tryParse(rawExpiry.toString()),
    instructions: _asText(data['instructions']),
    serverCanSendTelegram: data.containsKey('canSendTelegram')
        ? _asBool(data['canSendTelegram'])
        : null,
    canSendEmail: _asBool(data['canSendEmail']),
    blockReasons: rawBlockReasons is List
        ? rawBlockReasons
            .map((Object? e) => e?.toString().trim() ?? '')
            .where((String e) => e.isNotEmpty)
            .toList()
        : const <String>[],
    fromStatusResponse: data.containsKey('isTelegramLinked') ||
        data.containsKey('consentActive') ||
        data.containsKey('canSendTelegram') ||
        data.containsKey('blockReasons') ||
        (data.containsKey('linked') && data.containsKey('consent')),
  );
}

/// هل كود الخطأ معناه إن الـ endpoint لسه مش موجود على السيرفر؟
bool isTelegramEndpointMissing(int failureCode) =>
    failureCode == 404 || failureCode == 501;
