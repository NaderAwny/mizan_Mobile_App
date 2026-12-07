import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/domain/model/contact_model/contact_model.dart';
import 'package:mizan/presentation/analytics/analytics_view.dart';
import 'package:mizan/presentation/assistant/view/assistant_chat_view.dart';
import 'package:mizan/presentation/auth_verification/auth_verification.dart';
import 'package:mizan/presentation/customers/contact_form_view.dart';
import 'package:mizan/presentation/customers/contact_profile_view.dart';
import 'package:mizan/presentation/customers/customers_view.dart';
import 'package:mizan/presentation/get_profile/get_profile.dart';
import 'package:mizan/presentation/home/home_view.dart';
import 'package:mizan/presentation/installments/installments_history/installments_history_view.dart';
import 'package:mizan/presentation/installments/installments_view.dart';
import 'package:mizan/presentation/notifications/notifications_view.dart';
import 'package:mizan/presentation/onboarding/onboarding_view.dart';
import 'package:mizan/presentation/operations/quick_collect_view.dart';
import 'package:mizan/presentation/operations/quick_pay_view.dart';
import 'package:mizan/presentation/operations/quick_purchase_view.dart';
import 'package:mizan/presentation/operations/quick_sale_view.dart';
import 'package:mizan/presentation/operations/quick_transaction_args.dart';
import 'package:mizan/presentation/register/register_view.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/select_user_type/select_user_type_view.dart';
import 'package:mizan/presentation/send_otp/send_otp_view.dart';
import 'package:mizan/presentation/splash/splash_view.dart';
import 'package:mizan/presentation/transactions/get_transaction_by_id/transaction_by_id_view.dart';
import 'package:mizan/presentation/transactions/transactions_view.dart';
import 'package:mizan/presentation/voice_note/create_voice_note_cubit/create_voice_note_view.dart';
import 'package:mizan/presentation/voice_note/get_voice_note_by_id_cubit/get_voice_note_by_id_view.dart';
import 'package:mizan/presentation/voice_note/get_voice_note_cubit/get_voice_note_view.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    navigatorKey: Routes.navigatorKey,
    initialLocation: Routes.splashRoute,
    routes: <RouteBase>[
      GoRoute(
        path: Routes.splashRoute,
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: Routes.onBoardingRoute,
        builder: (context, state) => const OnBoardingView(),
      ),
      GoRoute(
        path: Routes.registerRoute,
        builder: (context, state) => const RegisterView(),
      ),
      GoRoute(
        path: Routes.sendOtpRoute,
        builder: (context, state) => SendOtp(
          initialEmail: state.extra is String ? state.extra as String : null,
        ),
      ),
      GoRoute(
        path: Routes.authVerificationRoute,
        builder: (context, state) {
          final Object? args = state.extra;
          final String? email;
          final bool isFromRegistration;
          if (args is AuthVerificationArgs) {
            email = args.email;
            isFromRegistration = args.isFromRegistration;
          } else if (args is String) {
            email = args;
            isFromRegistration = false;
          } else {
            email = null;
            isFromRegistration = false;
          }
          return AuthVerification(
            initialEmail: email,
            isFromRegistration: isFromRegistration,
          );
        },
      ),
      GoRoute(
        path: Routes.selectUserRoute,
        builder: (context, state) => const SelectUserTypeView(),
      ),
      GoRoute(
        path: Routes.homeRoute,
        builder: (context, state) => const HomeView(),
      ),
      GoRoute(
        path: Routes.customersRoute,
        builder: (context, state) => const CustomersView(),
      ),
      GoRoute(
        path: Routes.contactFormRoute,
        builder: (context, state) => ContactFormView(
          contact: state.extra is Contact ? state.extra as Contact : null,
        ),
      ),
      GoRoute(
        path: Routes.contactProfileRoute,
        builder: (context, state) => ContactProfileView(
          contactId: state.extra is String ? state.extra as String : '',
        ),
      ),
      GoRoute(
        path: Routes.transactionsRoute,
        builder: (context, state) => const TransactionsView(),
      ),
      GoRoute(
        path: Routes.installmentsRoute,
        builder: (context, state) => const InstallmentsView(),
      ),
      GoRoute(
        path: Routes.installmentsHistoryRoute,
        builder: (context, state) => const InstallmentsHistoryView(),
      ),
      GoRoute(
        path: Routes.analyticsRoute,
        builder: (context, state) => const AnalyticsView(),
      ),
      GoRoute(
        path: Routes.notificationsRoute,
        builder: (context, state) => const NotificationsView(),
      ),
      GoRoute(
        path: Routes.quickSaleRoute,
        builder: (context, state) => QuickSaleView(
          args: state.extra is QuickTransactionArgs
              ? state.extra as QuickTransactionArgs
              : null,
        ),
      ),
      GoRoute(
        path: Routes.quickPurchaseRoute,
        builder: (context, state) => QuickPurchaseView(
          args: state.extra is QuickTransactionArgs
              ? state.extra as QuickTransactionArgs
              : null,
        ),
      ),
      GoRoute(
        path: Routes.quickCollectRoute,
        builder: (context, state) => const QuickCollectView(),
      ),
      GoRoute(
        path: Routes.quickPayRoute,
        builder: (context, state) => const QuickPayView(),
      ),
      GoRoute(
        path: Routes.profileRoute,
        builder: (context, state) => const GetProfileView(),
      ),
      GoRoute(
        path: Routes.transactionDetailsRoute,
        builder: (context, state) {
          final String id = state.extra is String ? state.extra as String : '';
          return TransactionDetailsView(transactionId: id, id: id);
        },
      ),
      GoRoute(
        path: Routes.voiceNotesListRoute,
        builder: (context, state) => const GetVoiceNoteView(),
      ),
      GoRoute(
        path: Routes.createVoiceNoteRoute,
        builder: (context, state) => const CreateVoiceNoteView(),
      ),
      GoRoute(
        path: Routes.voiceNoteDetailsRoute,
        builder: (context, state) => GetVoiceNoteByIdView(
          id: state.extra is String ? state.extra as String : '',
        ),
      ),
      GoRoute(
        path: Routes.assistantRoute,
        builder: (context, state) => const AssistantChatView(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text(AppStrings.noRouteFound)),
      body: const Center(child: Text(AppStrings.noRouteFound)),
    ),
  );
}
