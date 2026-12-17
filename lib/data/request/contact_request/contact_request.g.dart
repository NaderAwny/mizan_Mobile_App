// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateContactRequest _$CreateContactRequestFromJson(
  Map<String, dynamic> json,
) => CreateContactRequest(
  json['name'] as String,
  json['phoneNumber'] as String,
  json['notes'] as String?,
  json['isVip'] as bool,
  json['contactEmail'] as String,
);

Map<String, dynamic> _$CreateContactRequestToJson(
  CreateContactRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'phoneNumber': instance.phoneNumber,
  'notes': ?instance.notes,
  'isVip': instance.isVip,
  'contactEmail': instance.contactEmail,
};

UpdateContactRequest _$UpdateContactRequestFromJson(
  Map<String, dynamic> json,
) => UpdateContactRequest(
  json['id'] as String,
  json['name'] as String,
  json['phoneNumber'] as String,
  json['notes'] as String?,
  json['isVip'] as bool,
  json['contactEmail'] as String,
);

Map<String, dynamic> _$UpdateContactRequestToJson(
  UpdateContactRequest instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'phoneNumber': instance.phoneNumber,
  'notes': ?instance.notes,
  'isVip': instance.isVip,
  'contactEmail': instance.contactEmail,
};

GetContactsRequest _$GetContactsRequestFromJson(Map<String, dynamic> json) =>
    GetContactsRequest(
      page: (json['page'] as num).toInt(),
      pageSize: (json['pageSize'] as num).toInt(),
      search: json['search'] as String?,
    );

Map<String, dynamic> _$GetContactsRequestToJson(GetContactsRequest instance) =>
    <String, dynamic>{
      'page': instance.page,
      'pageSize': instance.pageSize,
      'search': ?instance.search,
    };

GetVipContactsRequest _$GetVipContactsRequestFromJson(
  Map<String, dynamic> json,
) => GetVipContactsRequest(
  page: (json['page'] as num).toInt(),
  pageSize: (json['pageSize'] as num).toInt(),
);

Map<String, dynamic> _$GetVipContactsRequestToJson(
  GetVipContactsRequest instance,
) => <String, dynamic>{'page': instance.page, 'pageSize': instance.pageSize};
