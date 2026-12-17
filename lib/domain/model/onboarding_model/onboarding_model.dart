import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_model.freezed.dart';

@freezed
abstract class SliderObject with _$SliderObject {
  const factory SliderObject({
    @Default('') String image,
    @Default('') String title,
    @Default('') String subTitle,
  }) = _SliderObject;
}
