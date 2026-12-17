import 'dart:io';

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
  @JsonKey(includeFromJson: false, includeToJson: false)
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
