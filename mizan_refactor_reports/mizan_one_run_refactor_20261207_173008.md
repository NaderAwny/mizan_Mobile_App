# Mizan One-Run Refactor Report

- Branch: `mizan-full-skill-implementation`
- Backup: `D:\mizan_app\mizan\.mizan_one_run_backup\20261207_173008`
- Result: **completed_with_review_items**
- Files changed: 44
- Navigation conversions: 55
- Manual review items: 0
- Remaining legacy matches: 0

## Converted navigation
- lib\presentation\auth_verification\auth_verification.dart: pushReplacementNamed -> context.go
- lib\presentation\auth_verification\auth_verification.dart: pushReplacementNamed -> context.go
- lib\presentation\customers\contact_profile_view.dart: pushNamed -> context.push
- lib\presentation\customers\contact_profile_view.dart: pushNamed -> context.push
- lib\presentation\customers\contact_profile_view.dart: pushNamed -> context.push
- lib\presentation\customers\customers_view.dart: pushNamed -> context.push
- lib\presentation\customers\customers_view.dart: pushNamed -> context.push
- lib\presentation\home\home_view.dart: pushNamed -> context.push
- lib\presentation\home\home_view.dart: pushNamed -> context.push
- lib\presentation\installments\installments_view.dart: pushNamed -> context.push
- lib\presentation\onboarding\onboarding_view.dart: pushReplacementNamed -> context.go
- lib\presentation\register\register_view.dart: pushNamed -> ctx.push
- lib\presentation\register\register_view.dart: pushNamed -> context.push
- lib\presentation\send_otp\send_otp_view.dart: pushNamed -> context.push
- lib\presentation\send_otp\send_otp_view.dart: pushNamed -> context.push
- lib\presentation\splash\splash_view.dart: pushReplacementNamed -> context.go
- lib\presentation\transactions\transactions_view.dart: pushNamed -> context.push
- lib\presentation\transactions\transactions_view.dart: pushNamed -> context.push
- lib\presentation\transactions\transactions_view.dart: pushNamed -> context.push
- lib\presentation\voice_note\create_voice_note_cubit\create_voice_note_view.dart: pushReplacementNamed -> context.go
- lib\presentation\voice_note\get_voice_note_by_id_cubit\get_voice_note_by_id_view.dart: pushNamed -> context.push
- lib\presentation\voice_note\get_voice_note_by_id_cubit\get_voice_note_by_id_view.dart: pushNamed -> context.push
- lib\presentation\voice_note\get_voice_note_by_id_cubit\get_voice_note_by_id_view.dart: pushNamed -> context.push
- lib\presentation\voice_note\get_voice_note_by_id_cubit\get_voice_note_by_id_view.dart: pushNamed -> context.push
- lib\presentation\voice_note\get_voice_note_by_id_cubit\get_voice_note_by_id_view.dart: pushNamed -> context.push
- lib\presentation\voice_note\get_voice_note_by_id_cubit\get_voice_note_by_id_view.dart: pushNamed -> context.push
- lib\presentation\voice_note\get_voice_note_cubit\get_voice_note_view.dart: MaterialPageRoute -> go_router push
- lib\presentation\voice_note\get_voice_note_cubit\get_voice_note_view.dart: MaterialPageRoute -> go_router push
- lib\presentation\transactions\widgets\transaction_card_item.dart: MaterialPageRoute -> go_router push
- lib\presentation\statistics\widgets\statistics_sections.dart: pushNamed -> context.push
- lib\presentation\statistics\widgets\statistics_sections.dart: pushNamed -> context.push
- lib\presentation\notifications\widgets\notification_card.dart: pushNamed -> context.push
- lib\presentation\installments\widgets\installment_plan_card.dart: pushNamed -> context.push
- lib\presentation\installments\installments_history\widgets\installment_timeline_card.dart: pushNamed -> context.push
- lib\presentation\home\widgets\hero_balance_card.dart: pushNamed -> context.push
- lib\presentation\home\widgets\home_header.dart: pushNamed -> context.push
- lib\presentation\home\widgets\mizan_drawer.dart: pushNamed -> context.push
- lib\presentation\home\widgets\mizan_drawer.dart: pushNamed -> context.push
- lib\presentation\home\widgets\mizan_drawer.dart: pushNamed -> context.push
- lib\presentation\home\widgets\mizan_drawer.dart: pushNamed -> context.push
- lib\presentation\home\widgets\mizan_drawer.dart: pushNamed -> context.push
- lib\presentation\home\widgets\mizan_drawer.dart: pushNamed -> context.push
- lib\presentation\home\widgets\mizan_drawer.dart: pushNamed -> context.push
- lib\presentation\home\widgets\mizan_drawer.dart: pushNamed -> context.push
- lib\presentation\home\widgets\monthly_summary_card.dart: pushNamed -> context.push
- lib\presentation\home\widgets\quick_actions_bar.dart: pushNamed -> context.push
- lib\presentation\home\widgets\quick_actions_bar.dart: pushNamed -> context.push
- lib\presentation\home\widgets\quick_actions_bar.dart: pushNamed -> context.push
- lib\presentation\home\widgets\quick_actions_bar.dart: pushNamed -> context.push
- lib\presentation\home\widgets\recent_transactions_section.dart: pushNamed -> context.push
- lib\presentation\home\widgets\transaction_item_tile.dart: MaterialPageRoute -> go_router push
- lib\presentation\customers\widgets\contact_profile_content.dart: MaterialPageRoute -> go_router push
- lib\presentation\auth_verification\widgets\header_section.dart: pushReplacementNamed -> context.go
- lib\presentation\assistant\view\assistant_chat_view.dart: pushNamed -> context.push
- transaction_remote_data_source.dart: request.toBody() -> request.toJson()

## Manual review
- None

## Remaining legacy navigation
- None found

## Errors
- flutter pub add go_router failed; add go_router dependency and rerun pub get.
- flutter pub get failed.
- flutter analyze reported issues.
- flutter test failed or one/more tests need attention.

## Notes
- `Navigator.pop` was intentionally retained for dialogs, sheets, and ordinary back/result handling.
- The app now uses `MaterialApp.router` with a shared `GoRouter`.
- Request DTO field names are preserved; nullable fields are omitted from JSON.
- `CreateVoiceNoteRequest.audioFile` is intentionally excluded from JSON because file upload is multipart, not JSON.
- Review every manual item before committing. Do not merge if analyze/tests fail.
