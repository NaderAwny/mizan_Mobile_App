// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SliderObject {

 String get image; String get title; String get subTitle;
/// Create a copy of SliderObject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SliderObjectCopyWith<SliderObject> get copyWith => _$SliderObjectCopyWithImpl<SliderObject>(this as SliderObject, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SliderObject&&(identical(other.image, image) || other.image == image)&&(identical(other.title, title) || other.title == title)&&(identical(other.subTitle, subTitle) || other.subTitle == subTitle));
}


@override
int get hashCode => Object.hash(runtimeType,image,title,subTitle);

@override
String toString() {
  return 'SliderObject(image: $image, title: $title, subTitle: $subTitle)';
}


}

/// @nodoc
abstract mixin class $SliderObjectCopyWith<$Res>  {
  factory $SliderObjectCopyWith(SliderObject value, $Res Function(SliderObject) _then) = _$SliderObjectCopyWithImpl;
@useResult
$Res call({
 String image, String title, String subTitle
});




}
/// @nodoc
class _$SliderObjectCopyWithImpl<$Res>
    implements $SliderObjectCopyWith<$Res> {
  _$SliderObjectCopyWithImpl(this._self, this._then);

  final SliderObject _self;
  final $Res Function(SliderObject) _then;

/// Create a copy of SliderObject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? image = null,Object? title = null,Object? subTitle = null,}) {
  return _then(_self.copyWith(
image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subTitle: null == subTitle ? _self.subTitle : subTitle // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SliderObject].
extension SliderObjectPatterns on SliderObject {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SliderObject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SliderObject() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SliderObject value)  $default,){
final _that = this;
switch (_that) {
case _SliderObject():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SliderObject value)?  $default,){
final _that = this;
switch (_that) {
case _SliderObject() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String image,  String title,  String subTitle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SliderObject() when $default != null:
return $default(_that.image,_that.title,_that.subTitle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String image,  String title,  String subTitle)  $default,) {final _that = this;
switch (_that) {
case _SliderObject():
return $default(_that.image,_that.title,_that.subTitle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String image,  String title,  String subTitle)?  $default,) {final _that = this;
switch (_that) {
case _SliderObject() when $default != null:
return $default(_that.image,_that.title,_that.subTitle);case _:
  return null;

}
}

}

/// @nodoc


class _SliderObject implements SliderObject {
  const _SliderObject({this.image = '', this.title = '', this.subTitle = ''});
  

@override@JsonKey() final  String image;
@override@JsonKey() final  String title;
@override@JsonKey() final  String subTitle;

/// Create a copy of SliderObject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SliderObjectCopyWith<_SliderObject> get copyWith => __$SliderObjectCopyWithImpl<_SliderObject>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SliderObject&&(identical(other.image, image) || other.image == image)&&(identical(other.title, title) || other.title == title)&&(identical(other.subTitle, subTitle) || other.subTitle == subTitle));
}


@override
int get hashCode => Object.hash(runtimeType,image,title,subTitle);

@override
String toString() {
  return 'SliderObject(image: $image, title: $title, subTitle: $subTitle)';
}


}

/// @nodoc
abstract mixin class _$SliderObjectCopyWith<$Res> implements $SliderObjectCopyWith<$Res> {
  factory _$SliderObjectCopyWith(_SliderObject value, $Res Function(_SliderObject) _then) = __$SliderObjectCopyWithImpl;
@override @useResult
$Res call({
 String image, String title, String subTitle
});




}
/// @nodoc
class __$SliderObjectCopyWithImpl<$Res>
    implements _$SliderObjectCopyWith<$Res> {
  __$SliderObjectCopyWithImpl(this._self, this._then);

  final _SliderObject _self;
  final $Res Function(_SliderObject) _then;

/// Create a copy of SliderObject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? image = null,Object? title = null,Object? subTitle = null,}) {
  return _then(_SliderObject(
image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subTitle: null == subTitle ? _self.subTitle : subTitle // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
