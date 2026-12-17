# مهام نقل الـ logic من الـ View للـ Cubit (للـ agent)

قواعد: ملف واحد في المرة. لا تغيّر أي سلوك. بعد كل ملف شغّل `flutter analyze`. ممنوع string/لون/رقم hardcoded (استخدم AppStrings/ColorManager/AppSize...).

## 1) `lib/presentation/assistant/ux/assistant_ui_signals.dart`
- L16: VIEW_LOGIC:switch — switch (
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 2) `lib/presentation/assistant/ux/comparison.dart`
- L25: VIEW_LOGIC:switch — switch (
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 3) `lib/presentation/assistant/ux/comparison_fetcher.dart`
- L32: VIEW_LOGIC:async/await — async
- L35: VIEW_LOGIC:DateTime.now — DateTime.now()
- L46: VIEW_LOGIC:async/await — await
- L47: VIEW_LOGIC:data-transform — .fold(
- L58: VIEW_LOGIC:async/await — await
- L64: VIEW_LOGIC:data-transform — .fold(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 4) `lib/presentation/assistant/ux/count_up_number.dart`
- L122: VIEW_LOGIC:switch — switch (
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 5) `lib/presentation/assistant/ux/orb_reactive.dart`
- L49: VIEW_LOGIC:DateTime.now — DateTime.now()
- L82: VIEW_LOGIC:DateTime.now — DateTime.now()
- L107: VIEW_LOGIC:DateTime.now — DateTime.now()
- L109: VIEW_LOGIC:switch — switch (
- L256: VIEW_LOGIC:helper-method — bool shouldRepaint(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 6) `lib/presentation/assistant/ux/sound_level_normalizer.dart`
- L17: VIEW_LOGIC:helper-method — double normalize(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 7) `lib/presentation/assistant/ux/suggestions.dart`
- L50: VIEW_LOGIC:switch — switch (
- L115: VIEW_LOGIC:data-transform — .where(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 8) `lib/presentation/assistant/view/assistant_chat_view.dart`
- L1: LONG_VIEW_FILE — 319 سطر
- L30: VIEW_LOGIC:getIt — getIt<
- L33: VIEW_LOGIC:getIt — getIt<
- L137: VIEW_LOGIC:DateTime.now — DateTime.now()
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 9) `lib/presentation/assistant/view/widgets/assistant_message_card.dart`
- L197: VIEW_LOGIC:helper-method — bool _hasMetric(
- L204: VIEW_LOGIC:helper-method — bool _hasPayloadItems(
- L212: VIEW_LOGIC:helper-method — List<dynamic> _extractItems(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 10) `lib/presentation/assistant/view/widgets/assistant_message_sections.dart`
- L77: VIEW_LOGIC:helper-method — String _formatDate(
- L79: VIEW_LOGIC:data-transform — DateTime.parse(
- L82: VIEW_LOGIC:data-transform — .split(
- L353: VIEW_LOGIC:DateTime.now — DateTime.now()
- L356: VIEW_LOGIC:DateTime.now — DateTime.now()
- L400: VIEW_LOGIC:data-transform — .padLeft(
- L400: VIEW_LOGIC:data-transform — .padLeft(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 11) `lib/presentation/assistant/view/widgets/assistant_orb.dart`
- L83: VIEW_LOGIC:switch — switch (
- L426: VIEW_LOGIC:helper-method — bool shouldRepaint(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 12) `lib/presentation/assistant/view/widgets/metric_summary_card.dart`
- L59: VIEW_LOGIC:async/await — async
- L64: VIEW_LOGIC:DateTime.now — DateTime.now()
- L74: VIEW_LOGIC:async/await — await
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 13) `lib/presentation/assistant/view/widgets/thinking_counter_widget.dart`
- L48: VIEW_LOGIC:helper-method — String _formatSeconds(
- L51: VIEW_LOGIC:data-transform — .padLeft(
- L51: VIEW_LOGIC:data-transform — .padLeft(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 14) `lib/presentation/assistant/view/widgets/voice_recording_cards.dart`
- L271: VIEW_LOGIC:data-transform — .replaceAll(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 15) `lib/presentation/auth_verification/auth_verification.dart`
- L1: LONG_VIEW_FILE — 836 سطر
- L43: VIEW_LOGIC:getIt — getIt<
- L219: VIEW_LOGIC:data-transform — .replaceAll(
- L220: VIEW_LOGIC:data-transform — .split(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 16) `lib/presentation/common/state_renderer/flow_dialog.dart`
- L21: VIEW_LOGIC:helper-method — static bool get isShowing =>
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 17) `lib/presentation/common/state_renderer/state_renderer.dart`
- L42: VIEW_LOGIC:switch — switch (
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 18) `lib/presentation/common/state_renderer/state_renderer_impl.dart`
- L14: VIEW_LOGIC:helper-method — String getMessage(
- L31: VIEW_LOGIC:helper-method — String getMessage(
- L33: VIEW_LOGIC:helper-method — String getTitle(
- L48: VIEW_LOGIC:helper-method — int get hashCode =>
- L62: VIEW_LOGIC:helper-method — String getMessage(
- L64: VIEW_LOGIC:helper-method — String getTitle(
- L79: VIEW_LOGIC:helper-method — int get hashCode =>
- L93: VIEW_LOGIC:helper-method — String getMessage(
- L95: VIEW_LOGIC:helper-method — String getTitle(
- L110: VIEW_LOGIC:helper-method — int get hashCode =>
- L120: VIEW_LOGIC:helper-method — String getMessage(
- L132: VIEW_LOGIC:helper-method — int get hashCode =>
- L143: VIEW_LOGIC:helper-method — String getMessage(
- L157: VIEW_LOGIC:helper-method — int get hashCode =>
- L170: VIEW_LOGIC:switch — switch (
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 19) `lib/presentation/customers/contact_form_view.dart`
- L1: LONG_VIEW_FILE — 439 سطر
- L27: VIEW_LOGIC:getIt — getIt<
- L57: VIEW_LOGIC:data-transform — .replaceAll(
- L58: VIEW_LOGIC:data-transform — .replaceAll(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 20) `lib/presentation/customers/contact_profile_view.dart`
- L1: LONG_VIEW_FILE — 349 سطر
- L33: VIEW_LOGIC:getIt — getIt<
- L44: VIEW_LOGIC:async/await — async
- L55: VIEW_LOGIC:async/await — await
- L160: VIEW_LOGIC:async/await — async
- L162: VIEW_LOGIC:async/await — await
- L210: VIEW_LOGIC:async/await — async
- L212: VIEW_LOGIC:async/await — await
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 21) `lib/presentation/customers/customers_view.dart`
- L31: VIEW_LOGIC:getIt — getIt<
- L241: VIEW_LOGIC:async/await — async
- L242: VIEW_LOGIC:async/await — await
- L261: VIEW_LOGIC:async/await — async
- L262: VIEW_LOGIC:async/await — await
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 22) `lib/presentation/customers/widgets/contact_card.dart`
- L27: VIEW_LOGIC:helper-method — Color _getAvatarBg(
- L40: VIEW_LOGIC:helper-method — Color _getAvatarTextColor(
- L53: VIEW_LOGIC:helper-method — String _getInitialLetter(
- L56: VIEW_LOGIC:data-transform — .substring(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 23) `lib/presentation/customers/widgets/contact_profile_header.dart`
- L16: VIEW_LOGIC:helper-method — String _getInitialLetter(
- L19: VIEW_LOGIC:data-transform — .substring(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 24) `lib/presentation/customers/widgets/contact_transaction_tile.dart`
- L23: VIEW_LOGIC:helper-method — bool get _isSale =>
- L28: VIEW_LOGIC:helper-method — String _formatDate(
- L32: VIEW_LOGIC:data-transform — .padLeft(
- L32: VIEW_LOGIC:data-transform — .padLeft(
- L32: VIEW_LOGIC:data-transform — .padLeft(
- L32: VIEW_LOGIC:data-transform — .padLeft(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 25) `lib/presentation/customers/widgets/vip_contact_card.dart`
- L27: VIEW_LOGIC:helper-method — String _getInitials(
- L28: VIEW_LOGIC:data-transform — .split(
- L30: VIEW_LOGIC:data-transform — .substring(
- L31: VIEW_LOGIC:data-transform — .substring(
- L31: VIEW_LOGIC:data-transform — .substring(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 26) `lib/presentation/get_profile/get_profile.dart`
- L32: VIEW_LOGIC:getIt — getIt<
- L35: VIEW_LOGIC:getIt — getIt<
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 27) `lib/presentation/get_profile/widgets/profile_content.dart`
- L137: VIEW_LOGIC:helper-method — String _mapUserType(
- L138: VIEW_LOGIC:switch — switch (
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 28) `lib/presentation/get_profile/widgets/profile_hero_header.dart`
- L167: VIEW_LOGIC:helper-method — String _getInitials(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 29) `lib/presentation/home/home_view.dart`
- L61: VIEW_LOGIC:getIt — getIt<
- L65: VIEW_LOGIC:getIt — getIt<
- L85: VIEW_LOGIC:DateTime.now — DateTime.now()
- L91: VIEW_LOGIC:getIt — getIt<
- L96: VIEW_LOGIC:getIt — getIt<
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 30) `lib/presentation/home/services/insights_service.dart`
- L25: VIEW_LOGIC:helper-method — int get hashCode =>
- L35: VIEW_LOGIC:helper-method — List<InsightItem> generateInsights(
- L44: VIEW_LOGIC:DateTime.now — DateTime.now()
- L63: VIEW_LOGIC:data-transform — DateTime.tryParse(
- L157: VIEW_LOGIC:helper-method — List<double> calculateDailyCumulativeNet(
- L162: VIEW_LOGIC:DateTime.now — DateTime.now()
- L179: VIEW_LOGIC:data-transform — DateTime.tryParse(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 31) `lib/presentation/home/widgets/center_assistant_orb_item.dart`
- L54: VIEW_LOGIC:async/await — async
- L56: VIEW_LOGIC:async/await — await
- L57: VIEW_LOGIC:async/await — await
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 32) `lib/presentation/home/widgets/custom_bottom_nav_bar.dart`
- L273: VIEW_LOGIC:helper-method — bool shouldRepaint(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 33) `lib/presentation/home/widgets/drawer_footer.dart`
- L23: VIEW_LOGIC:DateTime.now — DateTime.now()
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 34) `lib/presentation/home/widgets/hero_balance_card.dart`
- L181: VIEW_LOGIC:DateTime.now — DateTime.now()
- L186: VIEW_LOGIC:DateTime.now — DateTime.now()
- L213: VIEW_LOGIC:helper-method — String _formatAmount(
- L216: VIEW_LOGIC:data-transform — .toStringAsFixed(
- L216: VIEW_LOGIC:data-transform — .split(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 35) `lib/presentation/home/widgets/home_dashboard_tab.dart`
- L43: VIEW_LOGIC:async/await — async
- L44: VIEW_LOGIC:DateTime.now — DateTime.now()
- L45: VIEW_LOGIC:async/await — await
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 36) `lib/presentation/home/widgets/mizan_drawer.dart`
- L75: VIEW_LOGIC:helper-method — List<_DrawerItemModel> _getDrawerItems(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 37) `lib/presentation/home/widgets/nav_bar_item.dart`
- L61: VIEW_LOGIC:async/await — async
- L63: VIEW_LOGIC:async/await — await
- L64: VIEW_LOGIC:async/await — await
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 38) `lib/presentation/home/widgets/sparkline_widget.dart`
- L46: VIEW_LOGIC:data-transform — .reduce(
- L47: VIEW_LOGIC:data-transform — .reduce(
- L119: VIEW_LOGIC:helper-method — bool shouldRepaint(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 39) `lib/presentation/home/widgets/transaction_item_tile.dart`
- L32: VIEW_LOGIC:helper-method — String _getSubtitle(
- L50: VIEW_LOGIC:helper-method — String _formatDate(
- L54: VIEW_LOGIC:DateTime.now — DateTime.now()
- L63: VIEW_LOGIC:data-transform — .padLeft(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 40) `lib/presentation/installments/installments_history/installments_history_view.dart`
- L29: VIEW_LOGIC:getIt — getIt<
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 41) `lib/presentation/installments/installments_view.dart`
- L31: VIEW_LOGIC:getIt — getIt<
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 42) `lib/presentation/installments/widgets/installment_status_style.dart`
- L110: VIEW_LOGIC:helper-method — static String getOrdinal(
- L118: VIEW_LOGIC:helper-method — static String formatAmount(
- L125: VIEW_LOGIC:helper-method — static String formatArabicDate(
- L135: VIEW_LOGIC:helper-method — static String formatShortDate(
- L143: VIEW_LOGIC:helper-method — static String getTodayFormatted(
- L144: VIEW_LOGIC:DateTime.now — DateTime.now()
- L148: VIEW_LOGIC:helper-method — static String getInitials(
- L150: VIEW_LOGIC:data-transform — .split(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 43) `lib/presentation/installments/widgets/installment_summary_grid.dart`
- L24: VIEW_LOGIC:helper-method — String _getUpcomingSubtitle(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 44) `lib/presentation/notifications/notifications_view.dart`
- L22: VIEW_LOGIC:getIt — getIt<
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 45) `lib/presentation/notifications/run_reminders_scan/run_reminders_sheet.dart`
- L27: VIEW_LOGIC:getIt — getIt<
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 46) `lib/presentation/notifications/widgets/notification_card.dart`
- L20: VIEW_LOGIC:async/await — async
- L24: VIEW_LOGIC:async/await — await
- L31: VIEW_LOGIC:async/await — await
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 47) `lib/presentation/notifications/widgets/notification_formatters.dart`
- L6: VIEW_LOGIC:helper-method — static String getGroupLabel(
- L15: VIEW_LOGIC:DateTime.now — DateTime.now()
- L31: VIEW_LOGIC:helper-method — static String formatRelativeTime(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 48) `lib/presentation/onboarding/onboarding_view.dart`
- L1: LONG_VIEW_FILE — 395 سطر
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 49) `lib/presentation/operations/quick_purchase_view.dart`
- L1: LONG_VIEW_FILE — 1623 سطر
- L35: VIEW_LOGIC:getIt — getIt<
- L56: VIEW_LOGIC:data-transform — .toStringAsFixed(
- L76: VIEW_LOGIC:DateTime.now — DateTime.now()
- L84: VIEW_LOGIC:DateTime.now — DateTime.now()
- L107: VIEW_LOGIC:data-transform — double.tryParse(
- L117: VIEW_LOGIC:data-transform — double.tryParse(
- L122: VIEW_LOGIC:DateTime.now — DateTime.now()
- L126: VIEW_LOGIC:DateTime.now — DateTime.now()
- L173: VIEW_LOGIC:data-transform — .toStringAsFixed(
- L181: VIEW_LOGIC:data-transform — double.tryParse(
- L186: VIEW_LOGIC:async/await — async
- L187: VIEW_LOGIC:async/await — await
- L210: VIEW_LOGIC:async/await — async
- L211: VIEW_LOGIC:async/await — await
- L214: VIEW_LOGIC:DateTime.now — DateTime.now()
- L234: VIEW_LOGIC:async/await — async
- L237: VIEW_LOGIC:async/await — await
- L254: VIEW_LOGIC:data-transform — num.tryParse(
- L264: VIEW_LOGIC:data-transform — num.tryParse(
- L529: VIEW_LOGIC:data-transform — double.tryParse(
- L1265: VIEW_LOGIC:data-transform — .toStringAsFixed(
- L1300: VIEW_LOGIC:DateTime.now — DateTime.now()
- L1386: VIEW_LOGIC:async/await — async
- L1388: VIEW_LOGIC:async/await — await
- L1391: VIEW_LOGIC:DateTime.now — DateTime.now()
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 50) `lib/presentation/operations/quick_sale_view.dart`
- L1: LONG_VIEW_FILE — 1619 سطر
- L35: VIEW_LOGIC:getIt — getIt<
- L56: VIEW_LOGIC:data-transform — .toStringAsFixed(
- L76: VIEW_LOGIC:DateTime.now — DateTime.now()
- L84: VIEW_LOGIC:DateTime.now — DateTime.now()
- L107: VIEW_LOGIC:data-transform — double.tryParse(
- L117: VIEW_LOGIC:data-transform — double.tryParse(
- L122: VIEW_LOGIC:DateTime.now — DateTime.now()
- L126: VIEW_LOGIC:DateTime.now — DateTime.now()
- L172: VIEW_LOGIC:data-transform — .toStringAsFixed(
- L180: VIEW_LOGIC:data-transform — double.tryParse(
- L185: VIEW_LOGIC:async/await — async
- L186: VIEW_LOGIC:async/await — await
- L209: VIEW_LOGIC:async/await — async
- L210: VIEW_LOGIC:async/await — await
- L213: VIEW_LOGIC:DateTime.now — DateTime.now()
- L233: VIEW_LOGIC:async/await — async
- L236: VIEW_LOGIC:async/await — await
- L253: VIEW_LOGIC:data-transform — num.tryParse(
- L263: VIEW_LOGIC:data-transform — num.tryParse(
- L527: VIEW_LOGIC:data-transform — double.tryParse(
- L1270: VIEW_LOGIC:data-transform — .toStringAsFixed(
- L1305: VIEW_LOGIC:DateTime.now — DateTime.now()
- L1387: VIEW_LOGIC:async/await — async
- L1389: VIEW_LOGIC:async/await — await
- L1392: VIEW_LOGIC:DateTime.now — DateTime.now()
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 51) `lib/presentation/operations/quick_transaction_args.dart`
- L35: VIEW_LOGIC:data-transform — .padLeft(
- L35: VIEW_LOGIC:data-transform — .padLeft(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 52) `lib/presentation/operations/widgets/contact_picker_bottom_sheet.dart`
- L30: VIEW_LOGIC:helper-method — bool get isFromDirectory =>
- L98: VIEW_LOGIC:getIt — getIt<
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 53) `lib/presentation/register/register_view.dart`
- L1: LONG_VIEW_FILE — 363 سطر
- L33: VIEW_LOGIC:getIt — getIt<
- L335: VIEW_LOGIC:helper-method — String? _firstNameHint(
- L345: VIEW_LOGIC:helper-method — String? _lastNameHint(
- L355: VIEW_LOGIC:helper-method — String? _emailHint(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 54) `lib/presentation/select_user_type/select_user_type_view.dart`
- L1: LONG_VIEW_FILE — 660 سطر
- L30: VIEW_LOGIC:getIt — getIt<
- L89: VIEW_LOGIC:helper-method — bool _isShopNameValid(
- L95: VIEW_LOGIC:helper-method — bool _canProceed(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 55) `lib/presentation/send_otp/send_otp_view.dart`
- L1: LONG_VIEW_FILE — 436 سطر
- L43: VIEW_LOGIC:getIt — getIt<
- L271: VIEW_LOGIC:helper-method — String? _emailHint(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 56) `lib/presentation/send_otp/widgets/countdown_timer_widget.dart`
- L40: VIEW_LOGIC:data-transform — .padLeft(
- L41: VIEW_LOGIC:data-transform — .padLeft(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 57) `lib/presentation/send_otp/widgets/send_button.dart`
- L75: VIEW_LOGIC:data-transform — .padLeft(
- L75: VIEW_LOGIC:data-transform — .padLeft(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 58) `lib/presentation/splash/splash_view.dart`
- L1: LONG_VIEW_FILE — 487 سطر
- L87: VIEW_LOGIC:getIt — getIt<
- L188: VIEW_LOGIC:switch — switch (
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 59) `lib/presentation/statistics/statistics_view.dart`
- L26: VIEW_LOGIC:DateTime.now — DateTime.now()
- L29: VIEW_LOGIC:getIt — getIt<
- L42: VIEW_LOGIC:async/await — async
- L45: VIEW_LOGIC:DateTime.now — DateTime.now()
- L52: VIEW_LOGIC:async/await — await
- L56: VIEW_LOGIC:DateTime.now — DateTime.now()
- L83: VIEW_LOGIC:async/await — async
- L86: VIEW_LOGIC:DateTime.now — DateTime.now()
- L87: VIEW_LOGIC:DateTime.now — DateTime.now()
- L90: VIEW_LOGIC:data-transform — .split(
- L92: VIEW_LOGIC:data-transform — int.tryParse(
- L93: VIEW_LOGIC:data-transform — int.tryParse(
- L97: VIEW_LOGIC:async/await — await
- L108: VIEW_LOGIC:data-transform — .padLeft(
- L127: VIEW_LOGIC:DateTime.now — DateTime.now()
- L132: VIEW_LOGIC:async/await — async
- L135: VIEW_LOGIC:async/await — await
- L138: VIEW_LOGIC:data-transform — .split(
- L140: VIEW_LOGIC:async/await — await
- L142: VIEW_LOGIC:DateTime.now — DateTime.now()
- L143: VIEW_LOGIC:async/await — await
- L149: VIEW_LOGIC:DateTime.now — DateTime.now()
- L150: VIEW_LOGIC:async/await — await
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 60) `lib/presentation/statistics/widgets/statistics_sections.dart`
- L37: VIEW_LOGIC:helper-method — static String formatMonthYearDisplay(
- L38: VIEW_LOGIC:data-transform — .split(
- L41: VIEW_LOGIC:data-transform — int.tryParse(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 61) `lib/presentation/transactions/get_transaction_by_id/transaction_by_id_view.dart`
- L1: LONG_VIEW_FILE — 1246 سطر
- L39: VIEW_LOGIC:getIt — getIt<
- L853: VIEW_LOGIC:DateTime.now — DateTime.now()
- L1145: VIEW_LOGIC:helper-method — String _getBadgeText(
- L1155: VIEW_LOGIC:helper-method — String _getAmountSubtitle(
- L1164: VIEW_LOGIC:helper-method — String _getPartyLabel(
- L1170: VIEW_LOGIC:helper-method — String _getTransactionTypeLabel(
- L1180: VIEW_LOGIC:helper-method — String _getPaymentMethodLabel(
- L1190: VIEW_LOGIC:helper-method — String _getInstallmentPlanModeLabel(
- L1198: VIEW_LOGIC:helper-method — String _formatAmount(
- L1219: VIEW_LOGIC:helper-method — DateTime _parseToLocal(
- L1221: VIEW_LOGIC:helper-method — String _formatDate(
- L1232: VIEW_LOGIC:helper-method — String _formatDateTime(
- L1238: VIEW_LOGIC:data-transform — .padLeft(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 62) `lib/presentation/transactions/pay_installment/pay_installment_sheet.dart`
- L45: VIEW_LOGIC:getIt — getIt<
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 63) `lib/presentation/transactions/pay_installment/widgets/pay_installment_sheet.dart`
- L42: VIEW_LOGIC:helper-method — String _formatAmount(
- L63: VIEW_LOGIC:helper-method — String _formatDateTime(
- L66: VIEW_LOGIC:data-transform — .padLeft(
- L71: VIEW_LOGIC:helper-method — String _formatDueDate(
- L83: VIEW_LOGIC:helper-method — int _overdueDays(
- L89: VIEW_LOGIC:DateTime.now — DateTime.now()
- L101: VIEW_LOGIC:helper-method — String _overdueLabel(
- L113: VIEW_LOGIC:helper-method — Color _overdueColor(
- L119: VIEW_LOGIC:helper-method — Color _overdueContainerColor(
- L125: VIEW_LOGIC:helper-method — String _getPartyLabel(
- L457: VIEW_LOGIC:DateTime.now — DateTime.now()
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 64) `lib/presentation/transactions/transactions_view.dart`
- L1: LONG_VIEW_FILE — 383 سطر
- L32: VIEW_LOGIC:getIt — getIt<
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 65) `lib/presentation/transactions/widgets/transaction_card_item.dart`
- L33: VIEW_LOGIC:helper-method — String _formatTime(
- L42: VIEW_LOGIC:data-transform — .padLeft(
- L50: VIEW_LOGIC:helper-method — String _getTitle(
- L99: VIEW_LOGIC:async/await — async
- L100: VIEW_LOGIC:async/await — await
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 66) `lib/presentation/voice_note/create_voice_note_cubit/create_voice_note_view.dart`
- L1: LONG_VIEW_FILE — 1466 سطر
- L38: VIEW_LOGIC:getIt — getIt<
- L130: VIEW_LOGIC:async/await — async
- L132: VIEW_LOGIC:async/await — await
- L133: VIEW_LOGIC:async/await — await
- L135: VIEW_LOGIC:DateTime.now — DateTime.now()
- L137: VIEW_LOGIC:async/await — await
- L164: VIEW_LOGIC:async/await — async
- L169: VIEW_LOGIC:async/await — await
- L181: VIEW_LOGIC:async/await — async
- L185: VIEW_LOGIC:async/await — await
- L189: VIEW_LOGIC:async/await — await
- L196: VIEW_LOGIC:async/await — async
- L201: VIEW_LOGIC:async/await — await
- L209: VIEW_LOGIC:async/await — await
- L216: VIEW_LOGIC:helper-method — String _formatDuration(
- L217: VIEW_LOGIC:data-transform — .padLeft(
- L218: VIEW_LOGIC:data-transform — .padLeft(
- L223: VIEW_LOGIC:async/await — async
- L225: VIEW_LOGIC:async/await — await
- L241: VIEW_LOGIC:async/await — async
- L243: VIEW_LOGIC:async/await — await
- L245: VIEW_LOGIC:DateTime.now — DateTime.now()
- L247: VIEW_LOGIC:DateTime.now — DateTime.now()
- L289: VIEW_LOGIC:data-transform — num.tryParse(
- L332: VIEW_LOGIC:DateTime.now — DateTime.now()
- L1108: VIEW_LOGIC:data-transform — num.tryParse(
- L1298: VIEW_LOGIC:DateTime.now — DateTime.now()
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 67) `lib/presentation/voice_note/get_voice_note_by_id_cubit/get_voice_note_by_id_view.dart`
- L1: LONG_VIEW_FILE — 1027 سطر
- L36: VIEW_LOGIC:getIt — getIt<
- L103: VIEW_LOGIC:async/await — async
- L105: VIEW_LOGIC:async/await — await
- L117: VIEW_LOGIC:async/await — await
- L119: VIEW_LOGIC:async/await — await
- L124: VIEW_LOGIC:async/await — await
- L141: VIEW_LOGIC:async/await — async
- L146: VIEW_LOGIC:async/await — await
- L149: VIEW_LOGIC:helper-method — double _getPlaybackPosition(
- L155: VIEW_LOGIC:helper-method — String _formatDuration(
- L159: VIEW_LOGIC:data-transform — .padLeft(
- L163: VIEW_LOGIC:data-transform — .padLeft(
- L167: VIEW_LOGIC:helper-method — DateTime _parseToLocal(
- L169: VIEW_LOGIC:helper-method — String _formatDate(
- L179: VIEW_LOGIC:helper-method — String _formatDateTime(
- L198: VIEW_LOGIC:switch — switch (
- L457: VIEW_LOGIC:data-transform — .substring(
- L697: VIEW_LOGIC:switch — switch (
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 68) `lib/presentation/voice_note/get_voice_note_cubit/get_voice_note_view.dart`
- L1: LONG_VIEW_FILE — 1401 سطر
- L45: VIEW_LOGIC:getIt — getIt<
- L48: VIEW_LOGIC:getIt — getIt<
- L141: VIEW_LOGIC:async/await — async
- L145: VIEW_LOGIC:async/await — await
- L154: VIEW_LOGIC:async/await — await
- L173: VIEW_LOGIC:async/await — await
- L178: VIEW_LOGIC:async/await — await
- L194: VIEW_LOGIC:helper-method — List<VoiceNoteModel> _filterItems(
- L200: VIEW_LOGIC:data-transform — .where(
- L219: VIEW_LOGIC:async/await — async
- L220: VIEW_LOGIC:async/await — await
- L229: VIEW_LOGIC:async/await — async
- L230: VIEW_LOGIC:async/await — await
- L239: VIEW_LOGIC:async/await — async
- L242: VIEW_LOGIC:async/await — await
- L246: VIEW_LOGIC:DateTime.now — DateTime.now()
- L247: VIEW_LOGIC:async/await — await
- L269: VIEW_LOGIC:async/await — await
- L351: VIEW_LOGIC:async/await — async
- L352: VIEW_LOGIC:async/await — await
- L965: VIEW_LOGIC:helper-method — String _formatRemaining(
- L974: VIEW_LOGIC:data-transform — .padLeft(
- L978: VIEW_LOGIC:data-transform — .padLeft(
- L983: VIEW_LOGIC:switch — switch (
- L1026: VIEW_LOGIC:helper-method — DateTime _parseToLocal(
- L1028: VIEW_LOGIC:helper-method — String _formatDate(
- L1394: VIEW_LOGIC:helper-method — bool shouldRepaint(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.

## 69) `lib/presentation/voice_note/widgets/voice_notes_summary_card.dart`
- L35: VIEW_LOGIC:helper-method — String _formatAmount(
- المطلوب: انقل المنطق للـ Cubit/State (getter أو method)، والـ View تقرأ بس. اعرض الـ diff قبل القبول.
