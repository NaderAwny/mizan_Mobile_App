import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_profile_model.freezed.dart';

@freezed
abstract class GetProfileModel with _$GetProfileModel {
  const factory GetProfileModel({
    @Default('') String id,
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String email,
    @Default('') String userType,
    @Default(false) bool isActive,
    GetProfileShopModel? shop,
  }) = _GetProfileModel;
}

@freezed
abstract class GetProfileShopModel with _$GetProfileShopModel {
  const factory GetProfileShopModel({
    @Default('') String id,
    @Default('') String shopName,
    @Default('') String address,
  }) = _GetProfileShopModel;
}
