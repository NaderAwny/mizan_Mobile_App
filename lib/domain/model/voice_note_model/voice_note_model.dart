import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mizan/app/utils/constants.dart';

part 'voice_note_model.freezed.dart';

@freezed
abstract class VoiceNoteModel with _$VoiceNoteModel {
  const VoiceNoteModel._();

  const factory VoiceNoteModel({
    @Default('') String id,
    @Default('') String audioPath,
    @Default('') String operationType,
    @Default('') String operationTypeLabel,
    @Default(0) num amount,
    @Default('') String operationDate,
    @Default('') String contactName,
    @Default('') String contactId,
    @Default('') String notes,
    @Default('') String createdAt,
  }) = _VoiceNoteModel;

  /// الرابط الكامل لملف الصوت (الـ API بيرجّع path نسبي)
  String get audioUrl {
    if (audioPath.isEmpty) return '';
    if (audioPath.startsWith('http')) return audioPath;
    final String normalized = audioPath.replaceAll('\\', '/');
    return '${Constants.baseUrl}${normalized.startsWith('/') ? '' : '/'}$normalized';
  }
}

@freezed
abstract class VoiceNotesPage with _$VoiceNotesPage {
  const VoiceNotesPage._();

  const factory VoiceNotesPage({
    @Default(<VoiceNoteModel>[]) List<VoiceNoteModel> items,
    @Default(0) int totalCount,
    @Default(1) int page,
    @Default(20) int pageSize,
    @Default(1) int totalPages,
  }) = _VoiceNotesPage;

  bool get hasNextPage => page < totalPages;
}

@freezed
abstract class VoiceNoteSummaryModel with _$VoiceNoteSummaryModel {
  const factory VoiceNoteSummaryModel({
    @Default(0.0) double totalSales,
    @Default(0.0) double totalPurchases,
    @Default(0.0) double net,
    @Default(0) int count,
    @Default('') String period,
  }) = _VoiceNoteSummaryModel;
}
