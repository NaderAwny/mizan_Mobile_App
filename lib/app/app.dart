import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/router/app_router.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/app/services/floating_assistant_service.dart';
import 'package:mizan/app/services/session_manager.dart';
import 'package:mizan/presentation/live_execution/live_execution_overlay.dart';
import 'package:mizan/presentation/resources/constants_manager.dart';
import 'package:mizan/presentation/resources/theme_manager.dart';

class MyApp extends StatefulWidget {
  const MyApp._internal();

  static const MyApp _instance = MyApp._internal();

  factory MyApp() => _instance;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  StreamSubscription<void>? _sessionSubscription;

  @override
  void initState() {
    super.initState();
    // دوسة الأيقونة العائمة تفتح المساعد في وضع الاستماع.
    if (getIt.isRegistered<FloatingAssistantService>()) {
      unawaited(
        getIt<FloatingAssistantService>().init(
          onOpenAssistant: () {
            AppRouter.router.push(Routes.assistantRoute, extra: true);
          },
        ),
      );
    }
    if (getIt.isRegistered<SessionManager>()) {
      _sessionSubscription = getIt<SessionManager>().onSessionExpired.listen((
        _,
      ) {
        AppRouter.goToLoginAndResetSession();
      });
    }
  }

  @override
  void dispose() {
    unawaited(_sessionSubscription?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: AppConstants.designSize,
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (BuildContext context, Widget? child) {
        return MaterialApp.router(
          title: 'Mizan',
          debugShowCheckedModeBanner: false,
          theme: getApplicationTheme(),
          routerConfig: AppRouter.router,
          // العرض الحي مرسوم فوق الشاشات الحقيقية من غير ما يلمس التنقل.
          builder: (BuildContext context, Widget? child) {
            return LiveExecutionOverlay(child: child ?? const SizedBox.shrink());
          },
          locale: const Locale('ar'),
          supportedLocales: const <Locale>[Locale('ar'), Locale('en')],
          localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
        );
      },
    );
  }
}
