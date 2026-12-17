// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GetProfileModel {

 String get id; String get firstName; String get lastName; String get email; String get userType; bool get isActive; GetProfileShopModel? get shop;
/// Create a copy of GetProfileModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetProfileModelCopyWith<GetProfileModel> get copyWith => _$GetProfileModelCopyWithImpl<GetProfileModel>(this as GetProfileModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetProfileModel&&(identical(other.id, id) || other.id == id)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.userType, userType) || other.userType == userType)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.shop, shop) || other.shop == shop));
}


@override
int get hashCode => Object.hash(runtimeType,id,firstName,lastName,email,userType,isActive,shop);

@override
String toString() {
  return 'GetProfileModel(id: $id, firstName: $firstName, lastName: $lastName, email: $email, userType: $userType, isActive: $isActive, shop: $shop)';
}


}

/// @nodoc
abstract mixin class $GetProfileModelCopyWith<$Res>  {
  factory $GetProfileModelCopyWith(GetProfileModel value, $Res Function(GetProfileModel) _then) = _$GetProfileModelCopyWithImpl;
@useResult
$Res call({
 String id, String firstName, String lastName, String email, String userType, bool isActive, GetProfileShopModel? shop
});


$GetProfileShopModelCopyWith<$Res>? get shop;

}
/// @nodoc
class _$GetProfileModelCopyWithImpl<$Res>
    implements $GetProfileModelCopyWith<$Res> {
  _$GetProfileModelCopyWithImpl(this._self, this._then);

  final GetProfileModel _self;
  final $Res Function(GetProfileModel) _then;

/// Create a copy of GetProfileModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? firstName = null,Object? lastName = null,Object? email = null,Object? userType = null,Object? isActive = null,Object? shop = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,shop: freezed == shop ? _self.shop : shop // ignore: cast_nullable_to_non_nullable
as GetProfileShopModel?,
  ));
}
/// Create a copy of GetProfileModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GetProfileShopModelCopyWith<$Res>? get shop {
    if (_self.shop == null) {
    return null;
  }

  return $GetProfileShopModelCopyWith<$Res>(_self.shop!, (value) {
    return _then(_self.copyWith(shop: value));
  });
}
}


/// Adds pattern-matching-related methods to [GetProfileModel].
extension GetProfileModelPatterns on GetProfileModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetProfileModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetProfileModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetProfileModel value)  $default,){
final _that = this;
switch (_that) {
case _GetProfileModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetProfileModel value)?  $default,){
final _that = this;
switch (_that) {
case _GetProfileModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String firstName,  String lastName,  String email,  String userType,  bool isActive,  GetProfileShopModel? shop)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetProfileModel() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.email,_that.userType,_that.isActive,_that.shop);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String firstName,  String lastName,  String email,  String userType,  bool isActive,  GetProfileShopModel? shop)  $default,) {final _that = this;
switch (_that) {
case _GetProfileModel():
return $default(_that.id,_that.firstName,_that.lastName,_that.email,_that.userType,_that.isActive,_that.shop);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String firstName,  String lastName,  String email,  String userType,  bool isActive,  GetProfileShopModel? shop)?  $default,) {final _that = this;
switch (_that) {
case _GetProfileModel() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.email,_that.userType,_that.isActive,_that.shop);case _:
  return null;

}
}

}

/// @nodoc


class _GetProfileModel implements GetProfileModel {
  const _GetProfileModel({this.id = '', this.firstName = '', this.lastName = '', this.email = '', this.userType = '', this.isActive = false, this.shop});
  

@override@JsonKey() final  String id;
@override@JsonKey() final  String firstName;
@override@JsonKey() final  String lastName;
@override@JsonKey() final  String email;
@override@JsonKey() final  String userType;
@override@JsonKey() final  bool isActive;
@override final  GetProfileShopModel? shop;

/// Create a copy of GetProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetProfileModelCopyWith<_GetProfileModel> get copyWith => __$GetProfileModelCopyWithImpl<_GetProfileModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetProfileModel&&(identical(other.id, id) || other.id == id)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.userType, userType) || other.userType == userType)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.shop, shop) || other.shop == shop));
}


@override
int get hashCode => Object.hash(runtimeType,id,firstName,lastName,email,userType,isActive,shop);

@override
String toString() {
  return 'GetProfileModel(id: $id, firstName: $firstName, lastName: $lastName, email: $email, userType: $userType, isActive: $isActive, shop: $shop)';
}


}

/// @nodoc
abstract mixin class _$GetProfileModelCopyWith<$Res> implements $GetProfileModelCopyWith<$Res> {
  factory _$GetProfileModelCopyWith(_GetProfileModel value, $Res Function(_GetProfileModel) _then) = __$GetProfileModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String firstName, String lastName, String email, String userType, bool isActive, GetProfileShopModel? shop
});


@override $GetProfileShopModelCopyWith<$Res>? get shop;

}
/// @nodoc
class __$GetProfileModelCopyWithImpl<$Res>
    implements _$GetProfileModelCopyWith<$Res> {
  __$GetProfileModelCopyWithImpl(this._self, this._then);

  final _GetProfileModel _self;
  final $Res Function(_GetProfileModel) _then;

/// Create a copy of GetProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? firstName = null,Object? lastName = null,Object? email = null,Object? userType = null,Object? isActive = null,Object? shop = freezed,}) {
  return _then(_GetProfileModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,shop: freezed == shop ? _self.shop : shop // ignore: cast_nullable_to_non_nullable
as GetProfileShopModel?,
  ));
}

/// Create a copy of GetProfileModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GetProfileShopModelCopyWith<$Res>? get shop {
    if (_self.shop == null) {
    return null;
  }

  return $GetProfileShopModelCopyWith<$Res>(_self.shop!, (value) {
    return _then(_self.copyWith(shop: value));
  });
}
}

/// @nodoc
mixin _$GetProfileShopModel {

 String get id; String get shopName; String get address;
/// Create a copy of GetProfileShopModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetProfileShopModelCopyWith<GetProfileShopModel> get copyWith => _$GetProfileShopModelCopyWithImpl<GetProfileShopModel>(this as GetProfileShopModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetProfileShopModel&&(identical(other.id, id) || other.id == id)&&(identical(other.shopName, shopName) || other.shopName == shopName)&&(identical(other.address, address) || other.address == address));
}


@override
int get hashCode => Object.hash(runtimeType,id,shopName,address);

@override
String toString() {
  return 'GetProfileShopModel(id: $id, shopName: $shopName, address: $address)';
}


}

/// @nodoc
abstract mixin class $GetProfileShopModelCopyWith<$Res>  {
  factory $GetProfileShopModelCopyWith(GetProfileShopModel value, $Res Function(GetProfileShopModel) _then) = _$GetProfileShopModelCopyWithImpl;
@useResult
$Res call({
 String id, String shopName, String address
});




}
/// @nodoc
class _$GetProfileShopModelCopyWithImpl<$Res>
    implements $GetProfileShopModelCopyWith<$Res> {
  _$GetProfileShopModelCopyWithImpl(this._self, this._then);

  final GetProfileShopModel _self;
  final $Res Function(GetProfileShopModel) _then;

/// Create a copy of GetProfileShopModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? shopName = null,Object? address = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shopName: null == shopName ? _self.shopName : shopName // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GetProfileShopModel].
extension GetProfileShopModelPatterns on GetProfileShopModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetProfileShopModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetProfileShopModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetProfileShopModel value)  $default,){
final _that = this;
switch (_that) {
case _GetProfileShopModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetProfileShopModel value)?  $default,){
final _that = this;
switch (_that) {
case _GetProfileShopModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String shopName,  String address)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetProfileShopModel() when $default != null:
return $default(_that.id,_that.shopName,_that.address);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String shopName,  String address)  $default,) {final _that = this;
switch (_that) {
case _GetProfileShopModel():
return $default(_that.id,_that.shopName,_that.address);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String shopName,  String address)?  $default,) {final _that = this;
switch (_that) {
case _GetProfileShopModel() when $default != null:
return $default(_that.id,_that.shopName,_that.address);case _:
  return null;

}
}

}

/// @nodoc


class _GetProfileShopModel implements GetProfileShopModel {
  const _GetProfileShopModel({this.id = '', this.shopName = '', this.address = ''});
  

@override@JsonKey() final  String id;
@override@JsonKey() final  String shopName;
@override@JsonKey() final  String address;

/// Create a copy of GetProfileShopModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetProfileShopModelCopyWith<_GetProfileShopModel> get copyWith => __$GetProfileShopModelCopyWithImpl<_GetProfileShopModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetProfileShopModel&&(identical(other.id, id) || other.id == id)&&(identical(other.shopName, shopName) || other.shopName == shopName)&&(identical(other.address, address) || other.address == address));
}


@override
int get hashCode => Object.hash(runtimeType,id,shopName,address);

@override
String toString() {
  return 'GetProfileShopModel(id: $id, shopName: $shopName, address: $address)';
}


}

/// @nodoc
abstract mixin class _$GetProfileShopModelCopyWith<$Res> implements $GetProfileShopModelCopyWith<$Res> {
  factory _$GetProfileShopModelCopyWith(_GetProfileShopModel value, $Res Function(_GetProfileShopModel) _then) = __$GetProfileShopModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String shopName, String address
});




}
/// @nodoc
class __$GetProfileShopModelCopyWithImpl<$Res>
    implements _$GetProfileShopModelCopyWith<$Res> {
  __$GetProfileShopModelCopyWithImpl(this._self, this._then);

  final _GetProfileShopModel _self;
  final $Res Function(_GetProfileShopModel) _then;

/// Create a copy of GetProfileShopModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? shopName = null,Object? address = null,}) {
  return _then(_GetProfileShopModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shopName: null == shopName ? _self.shopName : shopName // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
