#!/usr/bin/env python3
# Mizan one-run migration: Navigator/RouteGenerator -> go_router, Request JSON -> json_serializable.
# Run from the Flutter project root:
#   py Mizan_One_Run_Refactor.py
#
# Safety:
# - refuses to run on branch "main" unless --allow-main is supplied
# - creates a timestamped backup before changing files
# - keeps Navigator.pop for dialogs/bottom-sheets/back actions
# - reports any navigation expression it cannot safely convert

from __future__ import annotations

import argparse
import datetime as dt
import json
import re
import shutil
import subprocess
import sys
from pathlib import Path
from typing import Optional


REQUEST_FILES = {
    "lib/data/request/assistant_request/assistant_request.dart": """import 'package:json_annotation/json_annotation.dart';

part 'assistant_request.g.dart';

String? _omitEmptyString(String? value) =>
    value == null || value.isEmpty ? null : value;

@JsonSerializable(includeIfNull: false)
class AssistantCommandRequest {
  @JsonKey(toJson: _omitEmptyString)
  final String? sessionId;
  final String text;

  const AssistantCommandRequest({this.sessionId, required this.text});

  factory AssistantCommandRequest.fromJson(Map<String, dynamic> json) =>
      _$AssistantCommandRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AssistantCommandRequestToJson(this);
}
""",
    "lib/data/request/auth_request/auth_request.dart": """import 'package:json_annotation/json_annotation.dart';

part 'auth_request.g.dart';

@JsonSerializable(includeIfNull: false)
class VerifyOtpRequest {
  final String email;
  final String code;

  const VerifyOtpRequest({required this.email, required this.code});

  factory VerifyOtpRequest.fromJson(Map<String, dynamic> json) =>
      _$VerifyOtpRequestFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyOtpRequestToJson(this);
}

@JsonSerializable(includeIfNull: false)
class SelectUserTypeRequest {
  final String userType;
  final String? shopName;
  final String? address;

  const SelectUserTypeRequest({
    required this.userType,
    this.shopName,
    this.address,
  });

  factory SelectUserTypeRequest.fromJson(Map<String, dynamic> json) =>
      _$SelectUserTypeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SelectUserTypeRequestToJson(this);
}

@JsonSerializable(includeIfNull: false)
class LogoutRequest {
  final String refreshToken;
  final String? deviceToken;

  const LogoutRequest({required this.refreshToken, this.deviceToken});

  factory LogoutRequest.fromJson(Map<String, dynamic> json) =>
      _$LogoutRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LogoutRequestToJson(this);
}
""",
    "lib/data/request/contact_request/contact_request.dart": """import 'package:json_annotation/json_annotation.dart';

part 'contact_request.g.dart';

@JsonSerializable(includeIfNull: false)
class CreateContactRequest {
  final String name;
  final String phoneNumber;
  final String? notes;
  final bool isVip;
  final String contactEmail;

  CreateContactRequest(
    this.name,
    this.phoneNumber,
    this.notes,
    this.isVip,
    this.contactEmail,
  );

  factory CreateContactRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateContactRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateContactRequestToJson(this);
}

@JsonSerializable(includeIfNull: false)
class UpdateContactRequest {
  final String id;
  final String name;
  final String phoneNumber;
  final String? notes;
  final bool isVip;
  final String contactEmail;

  UpdateContactRequest(
    this.id,
    this.name,
    this.phoneNumber,
    this.notes,
    this.isVip,
    this.contactEmail,
  );

  factory UpdateContactRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateContactRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateContactRequestToJson(this);
}

@JsonSerializable(includeIfNull: false)
class GetContactsRequest {
  final int page;
  final int pageSize;
  final String? search;

  GetContactsRequest({required this.page, required this.pageSize, this.search});

  factory GetContactsRequest.fromJson(Map<String, dynamic> json) =>
      _$GetContactsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetContactsRequestToJson(this);
}

@JsonSerializable(includeIfNull: false)
class GetVipContactsRequest {
  final int page;
  final int pageSize;

  GetVipContactsRequest({required this.page, required this.pageSize});

  factory GetVipContactsRequest.fromJson(Map<String, dynamic> json) =>
      _$GetVipContactsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetVipContactsRequestToJson(this);
}
""",
    "lib/data/request/device_request/device_request.dart": """import 'package:json_annotation/json_annotation.dart';

part 'device_request.g.dart';

@JsonSerializable(includeIfNull: false)
class RegisterDeviceRequest {
  final String token;
  final String platform;
  final String? deviceId;

  const RegisterDeviceRequest({
    required this.token,
    this.platform = 'Android',
    this.deviceId,
  });

  factory RegisterDeviceRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterDeviceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterDeviceRequestToJson(this);
}

@JsonSerializable(includeIfNull: false)
class UnregisterDeviceRequest {
  final String token;

  const UnregisterDeviceRequest({required this.token});

  factory UnregisterDeviceRequest.fromJson(Map<String, dynamic> json) =>
      _$UnregisterDeviceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UnregisterDeviceRequestToJson(this);
}
""",
    "lib/data/request/register_request/register_request.dart": """import 'package:json_annotation/json_annotation.dart';

part 'register_request.g.dart';

@JsonSerializable(includeIfNull: false)
class RegisterRequest {
  final String email;
  final String firstName;
  final String lastName;

  RegisterRequest({
    required this.email,
    required this.firstName,
    required this.lastName,
  });

  factory RegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterRequestToJson(this);
}
""",
    "lib/data/request/send_otp/send_otp.dart": """import 'package:json_annotation/json_annotation.dart';

part 'send_otp.g.dart';

@JsonSerializable(includeIfNull: false)
class SendOtpRequest {
  final String email;

  SendOtpRequest({required this.email});

  factory SendOtpRequest.fromJson(Map<String, dynamic> json) =>
      _$SendOtpRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SendOtpRequestToJson(this);
}
""",
    "lib/data/request/transaction_request/transaction_request.dart": """import 'package:json_annotation/json_annotation.dart';

part 'transaction_request.g.dart';

@JsonSerializable(includeIfNull: false)
class CustomInstallmentItem {
  final num amount;
  final String dueDate; // ISO-8601

  CustomInstallmentItem({required this.amount, required this.dueDate});

  factory CustomInstallmentItem.fromJson(Map<String, dynamic> json) =>
      _$CustomInstallmentItemFromJson(json);

  Map<String, dynamic> toJson() => _$CustomInstallmentItemToJson(this);
}

@JsonSerializable(includeIfNull: false)
class CreateTransactionRequest {
  final String? contactId;
  final String? partyName;
  final String type; // "Sale" | "Purchase"
  final num amount;
  final String paymentMethod; // "Cash" | "Installments"
  final String transactionDate; // ISO-8601
  final String? noteText;

  final bool isInstallment;
  final String? installmentPlanMode; // "Automatic" | "Custom" | null

  // Automatic only
  final int? installmentCount;
  final String? frequency; // "Weekly" | "Monthly" | "Yearly"
  final String? firstInstallmentDate;

  // Custom only
  final List<CustomInstallmentItem>? customInstallments;

  CreateTransactionRequest({
    this.contactId,
    this.partyName,
    required this.type,
    required this.amount,
    required this.paymentMethod,
    required this.transactionDate,
    this.noteText,
    this.isInstallment = false,
    this.installmentPlanMode,
    this.installmentCount,
    this.frequency,
    this.firstInstallmentDate,
    this.customInstallments,
  });

  factory CreateTransactionRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateTransactionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateTransactionRequestToJson(this);
}
""",
    "lib/data/request/voice_note_request/voice_note_request.dart": """import 'dart:io';

import 'package:json_annotation/json_annotation.dart';

part 'voice_note_request.g.dart';

class VoiceNoteOperationType {
  static const String sale = 'Sale';
  static const String purchase = 'Purchase';
  static const String installmentCollection = 'InstallmentCollection';
  static const String installmentPayment = 'InstallmentPayment';
}

@JsonSerializable(includeIfNull: false, createFactory: false)
class CreateVoiceNoteRequest {
  @JsonKey(ignore: true)
  final File audioFile;
  final String operationType;
  final num amount;
  final String operationDate;
  final String? contactId;
  final String? partyName;
  final String? notes;

  CreateVoiceNoteRequest({
    required this.audioFile,
    required this.operationType,
    required this.amount,
    required this.operationDate,
    this.contactId,
    this.partyName,
    this.notes,
  });

  Map<String, dynamic> toJson() => _$CreateVoiceNoteRequestToJson(this);
}
""",
}

ROUTES_DART = """import 'package:flutter/material.dart';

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
}

class AuthVerificationArgs {
  final String? email;
  final bool isFromRegistration;

  const AuthVerificationArgs({this.email, this.isFromRegistration = false});
}
"""

APP_ROUTER_DART = """import 'package:flutter/material.dart';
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
"""

APP_DART = """import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/app/router/app_router.dart';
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
"""

def run(cmd: list[str], cwd: Path, log: list[str]) -> int:
    log.append("$ " + " ".join(cmd))
    print("\n$ " + " ".join(cmd), flush=True)
    try:
        p = subprocess.run(cmd, cwd=cwd, text=True, stdout=subprocess.PIPE,
                           stderr=subprocess.STDOUT, errors="replace")
        output = p.stdout or ""
        log.append(output)
        print(output[-12000:], flush=True)
        log.append(f"[exit_code={p.returncode}]")
        return p.returncode
    except FileNotFoundError as e:
        log.append(str(e))
        print(str(e), flush=True)
        return 127

def split_top_level_args(source: str) -> list[str]:
    args, start, depth = [], 0, 0
    quote, escaped = None, False
    for i, ch in enumerate(source):
        if quote:
            if escaped:
                escaped = False
            elif ch == "\\":
                escaped = True
            elif ch == quote:
                quote = None
            continue
        if ch in ("'", '"'):
            quote = ch
        elif ch in "([{<":
            depth += 1
        elif ch in ")]}>":
            depth = max(0, depth - 1)
        elif ch == "," and depth == 0:
            item = source[start:i].strip()
            if item:
                args.append(item)
            start = i + 1
    tail = source[start:].strip()
    if tail:
        args.append(tail)
    return args

def find_call_end(text: str, open_paren: int) -> Optional[int]:
    depth, quote, escaped = 0, None, False
    for i in range(open_paren, len(text)):
        ch = text[i]
        if quote:
            if escaped:
                escaped = False
            elif ch == "\\":
                escaped = True
            elif ch == quote:
                quote = None
            continue
        if ch in ("'", '"'):
            quote = ch
        elif ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
            if depth == 0:
                return i
    return None

def add_import(text: str, import_line: str) -> str:
    if import_line in text:
        return text
    lines = text.splitlines()
    import_indices = [i for i, line in enumerate(lines) if line.startswith("import ")]
    if import_indices:
        idx = import_indices[-1] + 1
        lines.insert(idx, import_line)
        return "\n".join(lines) + ("\n" if text.endswith("\n") else "")
    return import_line + "\n\n" + text

def convert_named_navigation(path: Path, text: str, converted: list[str], manual: list[str]) -> str:
    # Match both Navigator.pushNamed(context, ...) and Navigator.of(context).pushNamed(...).
    pattern = re.compile(
        r"Navigator(?:\.of\(\s*(?P<ctx>[\w.]+)\s*,?\s*\))?\."
        r"(?P<method>pushNamed|pushReplacementNamed)\s*\("
    )
    offset = 0
    while True:
        m = pattern.search(text, offset)
        if not m:
            break
        open_paren = m.end() - 1
        end = find_call_end(text, open_paren)
        if end is None:
            manual.append(f"{path}: unclosed {m.group('method')} call")
            offset = open_paren + 1
            continue
        raw_args = text[open_paren + 1:end]
        args = split_top_level_args(raw_args)
        is_static = m.group("ctx") is None
        if is_static:
            if len(args) < 2:
                manual.append(f"{path}: cannot parse static {m.group('method')}: {raw_args[:120]}")
                offset = end + 1
                continue
            context_expr, route_expr = args[0], args[1]
            remaining = args[2:]
        else:
            context_expr, route_expr = m.group("ctx"), args[0] if args else ""
            remaining = args[1:]
        if not route_expr:
            manual.append(f"{path}: missing route expression in {m.group('method')}")
            offset = end + 1
            continue
        extra = None
        other_named = []
        for arg in remaining:
            if arg.startswith("arguments:"):
                extra = arg.split(":", 1)[1].strip()
            else:
                other_named.append(arg)
        if other_named:
            manual.append(f"{path}: unhandled named args in {m.group('method')}: {other_named}")
            offset = end + 1
            continue
        method = "go" if m.group("method") == "pushReplacementNamed" else "push"
        replacement = f"{context_expr}.{method}({route_expr}"
        if extra is not None:
            replacement += f", extra: {extra}"
        replacement += ")"
        text = text[:m.start()] + replacement + text[end + 1:]
        converted.append(f"{path}: {m.group('method')} -> {context_expr}.{method}")
        offset = m.start() + len(replacement)
    return text

def convert_direct_material_routes(path: Path, text: str, converted: list[str], manual: list[str]) -> str:
    # These five direct MaterialPageRoute cases are known in this codebase.
    pattern = re.compile(
        r"Navigator(?:\.of\(\s*(?P<ctx>[\w.]+)\s*,?\s*\))?\.push"
        r"(?P<generic><\s*\w+\s*>)?\s*\("
    )
    offset = 0
    while True:
        m = pattern.search(text, offset)
        if not m:
            break
        op = m.end() - 1
        end = find_call_end(text, op)
        if end is None:
            manual.append(f"{path}: unclosed Navigator.push")
            offset = op + 1
            continue
        raw = text[op + 1:end]
        args = split_top_level_args(raw)
        if m.group("ctx") is None:
            if len(args) < 2:
                offset = end + 1
                continue
            ctx, route_body = args[0], ",".join(args[1:])
        else:
            ctx, route_body = m.group("ctx"), raw
        if "MaterialPageRoute" not in route_body:
            offset = end + 1
            continue
        replacement = None
        if "CreateVoiceNoteView" in route_body:
            replacement = f"{ctx}.push<bool>(Routes.createVoiceNoteRoute)"
        elif "GetVoiceNoteByIdView" in route_body:
            id_match = re.search(r"\bid:\s*([A-Za-z_]\w*(?:\.[A-Za-z_]\w*)*)", route_body)
            if id_match:
                replacement = f"{ctx}.push<bool>(Routes.voiceNoteDetailsRoute, extra: {id_match.group(1)})"
        elif "TransactionDetailsView" in route_body:
            id_match = re.search(r"\bid:\s*([A-Za-z_]\w*(?:\.[A-Za-z_]\w*)*)", route_body)
            if id_match:
                replacement = f"{ctx}.push(Routes.transactionDetailsRoute, extra: {id_match.group(1)})"
        if replacement:
            text = text[:m.start()] + replacement + text[end + 1:]
            converted.append(f"{path}: MaterialPageRoute -> go_router push")
            offset = m.start() + len(replacement)
        else:
            manual.append(f"{path}: direct MaterialPageRoute needs manual review: {raw[:180].replace(chr(10), ' ')}")
            offset = end + 1
    return text

def main() -> int:
    parser = argparse.ArgumentParser(description="Safely migrate Mizan navigation and request JSON serialization.")
    parser.add_argument("--project", default=".", help="Flutter project root (default: current directory)")
    parser.add_argument("--allow-main", action="store_true", help="Allow running on main (not recommended)")
    parser.add_argument("--restore-backup", help="Restore a previous backup by timestamp, e.g. 20261207_173000")
    args = parser.parse_args()

    project = Path(args.project).resolve()
    if not (project / "pubspec.yaml").is_file() or not (project / "lib").is_dir():
        print("ERROR: Run this script from the Mizan Flutter project root (pubspec.yaml + lib/ required).")
        return 2

    if args.restore_backup:
        backup_to_restore = project / ".mizan_one_run_backup" / args.restore_backup
        if not backup_to_restore.is_dir():
            print(f"ERROR: Backup not found: {backup_to_restore}")
            return 4
        for source in backup_to_restore.rglob("*"):
            if source.is_file():
                rel = source.relative_to(backup_to_restore)
                destination = project / rel
                destination.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(source, destination)
        # These were created by this migration and did not exist in the supplied project ZIP.
        router_dir = project / "lib/app/router"
        if not (backup_to_restore / "lib/app/router").exists() and router_dir.exists():
            shutil.rmtree(router_dir)
        for request_rel in REQUEST_FILES:
            generated = (project / request_rel).with_suffix(".g.dart")
            if generated.exists() and not (backup_to_restore / generated.relative_to(project)).exists():
                generated.unlink()
        print(f"Restored backed-up files from: {backup_to_restore}")
        print("Generated router files and request serializers created by the migration were removed where applicable.")
        return 0

    git = shutil.which("git")
    branch = "unknown"
    git_status = "git unavailable"
    if git:
        try:
            branch = subprocess.check_output([git, "branch", "--show-current"], cwd=project, text=True).strip() or "detached"
            git_status = subprocess.check_output([git, "status", "--short"], cwd=project, text=True).strip()
        except Exception as e:
            git_status = f"Could not read git status: {e}"
    if branch == "main" and not args.allow_main:
        print("STOP: Current branch is main. Switch to your working branch first, then rerun.")
        return 3

    stamp = dt.datetime.now().strftime("%Y%m%d_%H%M%S")
    backup = project / ".mizan_one_run_backup" / stamp
    report_dir = project / "mizan_refactor_reports"
    backup.mkdir(parents=True, exist_ok=True)
    report_dir.mkdir(parents=True, exist_ok=True)

    touched: set[Path] = set()
    converted: list[str] = []
    manual: list[str] = []
    log: list[str] = []
    errors: list[str] = []

    def backup_file(path: Path):
        if path.exists():
            rel = path.relative_to(project)
            dest = backup / rel
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(path, dest)

    def write_file(rel: str, content: str):
        p = project / rel
        backup_file(p)
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(content, encoding="utf-8", newline="\n")
        touched.add(p)

    # Backup all planned source files before the first edit.
    planned = [
        project / "pubspec.yaml", project / "pubspec.lock",
        project / "lib/app/app.dart",
        project / "lib/presentation/resources/routes_manager.dart",
        project / "lib/app/services/notification_service.dart",
    ] + [project / p for p in REQUEST_FILES]
    for p in planned:
        backup_file(p)

    # Create the router package and replace MaterialApp route configuration.
    write_file("lib/app/router/routes.dart", ROUTES_DART)
    write_file("lib/app/router/app_router.dart", APP_ROUTER_DART)
    write_file("lib/app/app.dart", APP_DART)

    # Keep a compatibility export for any external/local import not caught below.
    write_file(
        "lib/presentation/resources/routes_manager.dart",
        "export 'package:mizan/app/router/routes.dart';\n",
    )

    # Convert all in-project references to the old Routes import and named navigation.
    dart_root = project / "lib"
    for path in dart_root.rglob("*.dart"):
        if any(part in {".dart_tool", "build", ".git", ".mizan_one_run_backup"} for part in path.parts):
            continue
        rel = path.relative_to(project)
        try:
            original = path.read_text(encoding="utf-8")
        except UnicodeDecodeError:
            continue
        updated = original
        if "package:mizan/presentation/resources/routes_manager.dart" in updated:
            updated = updated.replace(
                "package:mizan/presentation/resources/routes_manager.dart",
                "package:mizan/app/router/routes.dart",
            )
        before_count = len(converted)
        updated = convert_named_navigation(rel, updated, converted, manual)
        updated = convert_direct_material_routes(rel, updated, converted, manual)

        # The notification service has no BuildContext; route through the shared GoRouter.
        if rel.as_posix() == "lib/app/services/notification_service.dart":
            updated = updated.replace(
                "import 'package:mizan/presentation/resources/routes_manager.dart';",
                "import 'package:mizan/app/router/app_router.dart';\nimport 'package:mizan/app/router/routes.dart';",
            )
            updated = updated.replace(
                "final NavigatorState? navState = Routes.navigatorKey.currentState;\n"
                "      if (navState != null) {\n"
                "        navState.pushNamed(Routes.notificationsRoute);\n"
                "      }",
                "AppRouter.router.push(Routes.notificationsRoute);",
            )
            updated = updated.replace(
                "navState.pushNamed(Routes.notificationsRoute);",
                "AppRouter.router.push(Routes.notificationsRoute);",
            )
            if "navState.pushNamed" in updated:
                manual.append(f"{rel}: notification navigation still contains NavigatorState.pushNamed")
        if len(converted) > before_count or updated != original:
            if re.search(r"\\b(?:context|ctx|dialogCtx)\\.(?:push|go)\\b", updated):
                updated = add_import(updated, "import 'package:go_router/go_router.dart';")
            backup_file(path)
            path.write_text(updated, encoding="utf-8", newline="\n")
            touched.add(path)

    # Rewrite Request DTOs with generated serialization. The source ZIP is the
    # reviewed baseline; the generated classes preserve its public constructors/field names.
    for rel, content in REQUEST_FILES.items():
        target = project / rel
        if not target.exists():
            errors.append(f"Missing expected request file: {rel}")
            continue
        current = target.read_text(encoding="utf-8")
        if "part '" in current and "@JsonSerializable" in current:
            manual.append(f"{rel}: already appears annotated; left as-is to avoid overwriting newer work")
            continue
        write_file(rel, content)

    # Use the generated method name consistently at the transaction data source.
    tx_source = project / "lib/data/data_source/transaction/transaction_remote_data_source.dart"
    if tx_source.exists():
        text = tx_source.read_text(encoding="utf-8")
        if "request.toBody()" in text:
            backup_file(tx_source)
            tx_source.write_text(text.replace("request.toBody()", "request.toJson()"), encoding="utf-8", newline="\n")
            touched.add(tx_source)
            converted.append("transaction_remote_data_source.dart: request.toBody() -> request.toJson()")

    # Ensure go_router dependency is declared using pub's resolver, not a guessed version.
    pubspec = project / "pubspec.yaml"
    pub_text = pubspec.read_text(encoding="utf-8")
    if not re.search(r"(?m)^\s+go_router\s*:", pub_text):
        code = run(["flutter", "pub", "add", "go_router"], project, log)
        if code != 0:
            errors.append("flutter pub add go_router failed; add go_router dependency and rerun pub get.")
    else:
        log.append("go_router dependency already exists; no pubspec dependency edit needed.")

    # Format touched Dart files before code generation.
    dart_files = sorted(str(p.relative_to(project)) for p in touched if p.suffix == ".dart")
    if dart_files:
        run(["dart", "format", *dart_files], project, log)

    # Resolve dependencies and generate all *.g.dart files.
    pub_code = run(["flutter", "pub", "get"], project, log)
    if pub_code != 0:
        errors.append("flutter pub get failed.")
    else:
        gen_code = run(
            ["dart", "run", "build_runner", "build", "--delete-conflicting-outputs"],
            project, log,
        )
        if gen_code != 0:
            errors.append("build_runner failed; inspect the report/log and fix generator errors.")

    # Static analysis and tests are always attempted, even if generation failed.
    analyze_code = run(["flutter", "analyze"], project, log)
    if analyze_code != 0:
        errors.append("flutter analyze reported issues.")
    test_code = run(["flutter", "test"], project, log)
    if test_code != 0:
        errors.append("flutter test failed or one/more tests need attention.")

    # Final audit: count remaining legacy route calls in lib/.
    legacy = []
    for path in dart_root.rglob("*.dart"):
        if path.name == "routes_manager.dart":
            continue
        try:
            content = path.read_text(encoding="utf-8")
        except Exception:
            continue
        for token in ("pushNamed(", "pushReplacementNamed(", "MaterialPageRoute<"):
            if token in content:
                legacy.append(f"{path.relative_to(project)}: contains {token}")

    report = {
        "project": str(project),
        "timestamp": stamp,
        "branch": branch,
        "git_status_before": git_status,
        "backup_directory": str(backup),
        "files_changed": sorted(str(p.relative_to(project)) for p in touched),
        "navigation_conversions": converted,
        "manual_review": sorted(set(manual)),
        "remaining_legacy_navigation": legacy,
        "errors": errors,
        "commands": log,
        "result": "completed_with_review_items" if (manual or legacy or errors) else "completed",
    }
    report_path = report_dir / f"mizan_one_run_refactor_{stamp}.json"
    report_path.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    md_path = report_dir / f"mizan_one_run_refactor_{stamp}.md"
    md = [
        "# Mizan One-Run Refactor Report", "",
        f"- Branch: `{branch}`",
        f"- Backup: `{backup}`",
        f"- Result: **{report['result']}**",
        f"- Files changed: {len(touched)}",
        f"- Navigation conversions: {len(converted)}",
        f"- Manual review items: {len(set(manual))}",
        f"- Remaining legacy matches: {len(legacy)}",
        "",
        "## Converted navigation", *([f"- {x}" for x in converted] or ["- None recorded"]),
        "",
        "## Manual review", *([f"- {x}" for x in sorted(set(manual))] or ["- None"]),
        "",
        "## Remaining legacy navigation", *([f"- {x}" for x in legacy] or ["- None found"]),
        "",
        "## Errors", *([f"- {x}" for x in errors] or ["- None"]),
        "",
        "## Notes",
        "- `Navigator.pop` was intentionally retained for dialogs, sheets, and ordinary back/result handling.",
        "- The app now uses `MaterialApp.router` with a shared `GoRouter`.",
        "- Request DTO field names are preserved; nullable fields are omitted from JSON.",
        "- `CreateVoiceNoteRequest.audioFile` is intentionally excluded from JSON because file upload is multipart, not JSON.",
        "- Review every manual item before committing. Do not merge if analyze/tests fail.",
    ]
    md_path.write_text("\n".join(md) + "\n", encoding="utf-8")

    print("\n" + "=" * 72)
    print("MIZAN MIGRATION FINISHED")
    print(f"Backup: {backup}")
    print(f"Report: {md_path}")
    print(f"JSON:   {report_path}")
    print(f"Changed files: {len(touched)} | Converted calls: {len(converted)}")
    print(f"Manual review: {len(set(manual))} | Legacy matches: {len(legacy)} | Errors: {len(errors)}")
    print("=" * 72)
    return 0 if not errors else 1

if __name__ == "__main__":
    raise SystemExit(main())
