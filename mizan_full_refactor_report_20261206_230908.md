# Mizan Full Refactor Report

- Branch: `mizan-full-skill-implementation`
- Backup: `not created`

## Automated changes
- Corrected paths: 0
- Domain model files reorganized: 0

## UI audit
| Finding | Count |
|---|---:|
| `hardcoded_ui_strings` | 254 |
| `hardcoded_colors` | 150 |
| `hardcoded_dimensions` | 1238 |
| `set_state` | 0 |
| `value_notifier` | 121 |
| `private_widget_builders` | 94 |
| `view_logic_candidates` | 488 |

## Large presentation files
- `lib/presentation/auth_verification/auth_verification.dart` — 1034 lines
- `lib/presentation/get_profile/get_profile.dart` — 661 lines
- `lib/presentation/home/widgets/hero_balance_card.dart` — 760 lines
- `lib/presentation/installments/widgets/installment_plan_card.dart` — 621 lines
- `lib/presentation/operations/quick_purchase_view.dart` — 1623 lines
- `lib/presentation/operations/quick_sale_view.dart` — 1619 lines
- `lib/presentation/operations/widgets/contact_picker_bottom_sheet.dart` — 719 lines
- `lib/presentation/register/register_view.dart` — 815 lines
- `lib/presentation/select_user_type/select_user_type_view.dart` — 799 lines
- `lib/presentation/send_otp/send_otp_view.dart` — 858 lines
- `lib/presentation/statistics/widgets/statistics_sections.dart` — 1175 lines
- `lib/presentation/transactions/transactions_view.dart` — 638 lines
- `lib/presentation/transactions/get_transaction_by_id/transaction_by_id_view.dart` — 1246 lines
- `lib/presentation/transactions/pay_installment/pay_installment_sheet.dart` — 653 lines
- `lib/presentation/voice_note/create_voice_note_cubit/create_voice_note_view.dart` — 1466 lines
- `lib/presentation/voice_note/get_voice_note_by_id_cubit/get_voice_note_by_id_view.dart` — 1027 lines
- `lib/presentation/voice_note/get_voice_note_cubit/get_voice_note_view.dart` — 1401 lines

## Views requiring logic review
- `lib/presentation/home.dart` — logic markers: 6, setState: 0, ValueNotifier: 0
- `lib/presentation/assistant/assistant_chat_cubit/assistant_chat_cubit.dart` — logic markers: 37, setState: 0, ValueNotifier: 0
- `lib/presentation/assistant/assistant_voice_cubit/assistant_voice_cubit.dart` — logic markers: 52, setState: 0, ValueNotifier: 0
- `lib/presentation/assistant/ux/comparison_fetcher.dart` — logic markers: 7, setState: 0, ValueNotifier: 0
- `lib/presentation/assistant/ux/orb_reactive.dart` — logic markers: 3, setState: 0, ValueNotifier: 4
- `lib/presentation/assistant/view/widgets/assistant_message_card.dart` — logic markers: 7, setState: 0, ValueNotifier: 4
- `lib/presentation/assistant/view/widgets/assistant_message_sections.dart` — logic markers: 5, setState: 0, ValueNotifier: 3
- `lib/presentation/auth_verification/verify_otp_cubit/verify_otp_cubit.dart` — logic markers: 3, setState: 0, ValueNotifier: 0
- `lib/presentation/customers/contact_profile_view.dart` — logic markers: 6, setState: 0, ValueNotifier: 0
- `lib/presentation/customers/customers_view.dart` — logic markers: 5, setState: 0, ValueNotifier: 0
- `lib/presentation/customers/contacts_cubit/contacts_cubit.dart` — logic markers: 16, setState: 0, ValueNotifier: 0
- `lib/presentation/customers/contact_form_cubit/contact_form_cubit.dart` — logic markers: 4, setState: 0, ValueNotifier: 0
- `lib/presentation/customers/contact_profile_cubit/contact_profile_cubit.dart` — logic markers: 9, setState: 0, ValueNotifier: 0
- `lib/presentation/get_profile/cubit/get_profile_cubit.dart` — logic markers: 7, setState: 0, ValueNotifier: 0
- `lib/presentation/home/widgets/custom_bottom_nav_bar.dart` — logic markers: 8, setState: 0, ValueNotifier: 0
- `lib/presentation/home/widgets/hero_balance_card.dart` — logic markers: 3, setState: 0, ValueNotifier: 11
- `lib/presentation/home/widgets/recent_transactions_section.dart` — logic markers: 3, setState: 0, ValueNotifier: 0
- `lib/presentation/installments/installments_dashboard/installments_dashboard_cubit.dart` — logic markers: 3, setState: 0, ValueNotifier: 0
- `lib/presentation/installments/installments_history/installments_history_cubit.dart` — logic markers: 6, setState: 0, ValueNotifier: 0
- `lib/presentation/logout/logout_cubit/logout_cubit.dart` — logic markers: 3, setState: 0, ValueNotifier: 0
- `lib/presentation/notifications/notifications_cubit/notifications_cubit.dart` — logic markers: 19, setState: 0, ValueNotifier: 0
- `lib/presentation/notifications/run_reminders_scan/run_reminders_scan_cubit.dart` — logic markers: 3, setState: 0, ValueNotifier: 0
- `lib/presentation/notifications/widgets/notification_card.dart` — logic markers: 5, setState: 0, ValueNotifier: 0
- `lib/presentation/onboarding/cubit/onboarding_cubit.dart` — logic markers: 3, setState: 0, ValueNotifier: 0
- `lib/presentation/operations/quick_purchase_view.dart` — logic markers: 22, setState: 0, ValueNotifier: 33
- `lib/presentation/operations/quick_sale_view.dart` — logic markers: 22, setState: 0, ValueNotifier: 33
- `lib/presentation/select_user_type/select_user_type_cubit/select_user_type_cubit.dart` — logic markers: 3, setState: 0, ValueNotifier: 0
- `lib/presentation/send_otp/cubit/send_otp_cubit/send_otp_cubit.dart` — logic markers: 5, setState: 0, ValueNotifier: 0
- `lib/presentation/splash/splash_cubit/splash_cubit.dart` — logic markers: 19, setState: 0, ValueNotifier: 0
- `lib/presentation/statistics/statistics_view.dart` — logic markers: 28, setState: 0, ValueNotifier: 0
- `lib/presentation/statistics/cubit/statistics_cubit.dart` — logic markers: 10, setState: 0, ValueNotifier: 0
- `lib/presentation/transactions/get_list_transaction/get_list_transaction_cubit.dart` — logic markers: 11, setState: 0, ValueNotifier: 0
- `lib/presentation/transactions/get_transaction_by_id/get_transaction_by_id_cubit.dart` — logic markers: 6, setState: 0, ValueNotifier: 0
- `lib/presentation/transactions/get_transaction_by_id/transaction_by_id_view.dart` — logic markers: 7, setState: 0, ValueNotifier: 0
- `lib/presentation/transactions/pay_installment/pay_installment_cubit.dart` — logic markers: 3, setState: 0, ValueNotifier: 0
- `lib/presentation/transactions/pay_installment/pay_installment_sheet.dart` — logic markers: 7, setState: 0, ValueNotifier: 0
- `lib/presentation/transactions/transaction_form_cubit/transaction_form_cubit.dart` — logic markers: 3, setState: 0, ValueNotifier: 0
- `lib/presentation/transactions/widgets/transactions_list_body.dart` — logic markers: 4, setState: 0, ValueNotifier: 0
- `lib/presentation/voice_note/create_voice_note_cubit/create_voice_note_cubit.dart` — logic markers: 9, setState: 0, ValueNotifier: 0
- `lib/presentation/voice_note/create_voice_note_cubit/create_voice_note_view.dart` — logic markers: 34, setState: 0, ValueNotifier: 0
- `lib/presentation/voice_note/get_voice_note_by_id_cubit/get_voice_note_by_id_cubit.dart` — logic markers: 6, setState: 0, ValueNotifier: 0
- `lib/presentation/voice_note/get_voice_note_by_id_cubit/get_voice_note_by_id_view.dart` — logic markers: 15, setState: 0, ValueNotifier: 0
- `lib/presentation/voice_note/get_voice_note_cubit/get_voice_note_cubit.dart` — logic markers: 6, setState: 0, ValueNotifier: 0
- `lib/presentation/voice_note/get_voice_note_cubit/get_voice_note_view.dart` — logic markers: 25, setState: 0, ValueNotifier: 0
- `lib/presentation/voice_note/voice_notes_summary_cubit/voice_notes_summary_cubit.dart` — logic markers: 3, setState: 0, ValueNotifier: 0

## Widget extraction candidates
- `lib/presentation/auth_verification/auth_verification.dart` — 6 private builder methods
- `lib/presentation/common/state_randrer/state_randrer.dart` — 8 private builder methods
- `lib/presentation/customers/contact_form_view.dart` — 5 private builder methods
- `lib/presentation/onboarding/onboarding_view.dart` — 1 private builder methods
- `lib/presentation/operations/quick_purchase_view.dart` — 10 private builder methods
- `lib/presentation/operations/quick_sale_view.dart` — 10 private builder methods
- `lib/presentation/register/register_view.dart` — 3 private builder methods
- `lib/presentation/select_user_type/select_user_type_view.dart` — 7 private builder methods
- `lib/presentation/send_otp/send_otp_view.dart` — 3 private builder methods
- `lib/presentation/transactions/get_transaction_by_id/transaction_by_id_view.dart` — 14 private builder methods
- `lib/presentation/transactions/pay_installment/pay_installment_sheet.dart` — 2 private builder methods
- `lib/presentation/voice_note/create_voice_note_cubit/create_voice_note_view.dart` — 9 private builder methods
- `lib/presentation/voice_note/get_voice_note_by_id_cubit/get_voice_note_by_id_view.dart` — 8 private builder methods
- `lib/presentation/voice_note/get_voice_note_cubit/get_voice_note_view.dart` — 7 private builder methods
- `lib/presentation/voice_note/widgets/voice_notes_summary_card.dart` — 1 private builder methods

## Important
This report is a static audit, not proof that every issue is fixed. Business-logic migration and stateful widget extraction are intentionally not guessed by regex. Review the candidates and refactor them with lifecycle and behavior tests.
