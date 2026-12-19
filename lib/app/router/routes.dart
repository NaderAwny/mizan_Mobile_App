import 'package:flutter/material.dart';

class Routes {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static const String splashRoute = '/';
  static const String onBoardingRoute = '/onboarding';
  static const String registerRoute = '/register';
  static const String sendOtpRoute = '/sendOtp';
  static const String authVerificationRoute = '/authVerification';
  static const String selectUserRoute = '/selectUser';
  static const String homeRoute = '/home';

  static const String customersRoute = '/customers';
  static const String contactFormRoute = '/contactForm';
  static const String contactProfileRoute = '/contactProfile';
  static const String transactionsRoute = '/transactions';
  static const String installmentsRoute = '/installments';
  static const String installmentsHistoryRoute = '/installmentsHistory';
  static const String analyticsRoute = '/analytics';
  static const String notificationsRoute = '/notifications';

  static const String quickSaleRoute = '/quickSale';
  static const String quickPurchaseRoute = '/quickPurchase';
  static const String quickCollectRoute = '/quickCollect';
  static const String quickPayRoute = '/quickPay';
  static const String profileRoute = '/profile';

  static const String transactionDetailsRoute = '/transactionDetails';

  static const String voiceNotesListRoute = '/voiceNotes';
  static const String createVoiceNoteRoute = '/createVoiceNote';
  static const String voiceNoteDetailsRoute = '/voiceNoteDetails';

  static const String assistantRoute = '/assistant';

  // RaaS v2
  static const String teamRoute = '/team';
  static const String ledgerScanRoute = '/ledgerScan';
  static const String raasSettingsRoute = '/raasSettings';
  static const String raasOnboardingRoute = '/raasOnboarding';
}

class AuthVerificationArgs {
  final String? email;
  final bool isFromRegistration;

  const AuthVerificationArgs({this.email, this.isFromRegistration = false});
}
