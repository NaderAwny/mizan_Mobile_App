import 'dart:async';

import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mizan/app/app.dart';
import 'package:mizan/app/utils/constants.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/services/notification_service.dart';
import 'package:mizan/app/services/payment_capture_service.dart';
import 'package:mizan/app/services/quick_access_service.dart';

Future<void> _wakeServer() async {
  try {
    await Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        validateStatus: (_) => true,
      ),
    ).head<void>(Constants.baseUrl);
  } catch (_) {}
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  unawaited(_wakeServer());
  await Firebase.initializeApp();
  await SystemChrome.setPreferredOrientations(<DeviceOrientation>[
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await configureDependencies();
  await getIt<NotificationService>().initialize();
  await QuickAccessService.initialize();
  // التقاط عمليات المحفظة: استهلاك الإشعارات المنتظرة ورفع القائمة المحلية.
  // فشله ما يوقفش تشغيل التطبيق (منصة غير مدعومة/صلاحية غير مفعلة).
  try {
    await getIt<PaymentCaptureService>().initialize();
  } catch (_) {}
  runApp(MyApp());
}
