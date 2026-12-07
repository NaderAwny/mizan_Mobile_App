import 'package:json_annotation/json_annotation.dart';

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
