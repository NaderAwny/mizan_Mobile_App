import 'package:mizan/app/utils/constants.dart';
import 'package:mizan/app/utils/extensions.dart';
import 'package:mizan/data/response/get_profile_responses/get_profile_responses.dart';
import 'package:mizan/domain/model/get_profile_model/get_profile_model.dart';

extension GetProfileMapper on GetProfileDataResponse {
  GetProfileModel toDomain() {
    final GetProfileShopData? shopData = data?.shop;
    return GetProfileModel(
      id: data?.id?.orEmpty() ?? Constants.empty,
      firstName: data?.firstName?.orEmpty() ?? Constants.empty,
      lastName: data?.lastName?.orEmpty() ?? Constants.empty,
      email: data?.email?.orEmpty() ?? Constants.empty,
      userType: data?.userType?.orEmpty() ?? Constants.empty,
      isActive: data?.isActive?.orFalse() ?? Constants.isFalse,
      shop: shopData == null
          ? null
          : GetProfileShopModel(
              id: shopData.id?.orEmpty() ?? Constants.empty,
              shopName: shopData.shopName?.orEmpty() ?? Constants.empty,
              address: shopData.address?.orEmpty() ?? Constants.empty,
            ),
    );
  }
}
