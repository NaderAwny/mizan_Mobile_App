import 'package:mizan/app/utils/constants.dart';
import 'package:mizan/presentation/resources/constants_manager.dart';

extension NonNullString on String? {
  String orEmpty() {
    if (this == null) {
      return AppConstants.empty;
    } else {
      return this!;
    }
  }
}

extension NonNullInteger on int? {
  int orZero() {
    if (this == null) {
      return Constants.zero;
    } else {
      return this!;
    }
  }
}

extension NonNullBool on bool? {
  bool orFalse() {
    if (this == null) {
      return Constants.isFalse;
    } else {
      return this!;
    }
  }
}

extension NonNullNum on num? {
  num orZeroNum() {
    if (this == null) {
      return Constants.zero;
    } else {
      return this!;
    }
  }
}
