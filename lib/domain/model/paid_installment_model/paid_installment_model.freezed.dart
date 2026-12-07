// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paid_installment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaidInstallmentModel {

 String get id; int get installmentNumber; num get amount; String get dueDate; bool get isPaid; String get paidAt; String get status;
/// Create a copy of PaidInstallmentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaidInstallmentModelCopyWith<PaidInstallmentModel> get copyWith => _$PaidInstallmentModelCopyWithImpl<PaidInstallmentModel>(this as PaidInstallmentModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaidInstallmentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.installmentNumber, installmentNumber) || other.installmentNumber == installmentNumber)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.isPaid, isPaid) || other.isPaid == isPaid)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,id,installmentNumber,amount,dueDate,isPaid,paidAt,status);

@override
String toString() {
  return 'PaidInstallmentModel(id: $id, installmentNumber: $installmentNumber, amount: $amount, dueDate: $dueDate, isPaid: $isPaid, paidAt: $paidAt, status: $status)';
}


}

/// @nodoc
abstract mixin class $PaidInstallmentModelCopyWith<$Res>  {
  factory $PaidInstallmentModelCopyWith(PaidInstallmentModel value, $Res Function(PaidInstallmentModel) _then) = _$PaidInstallmentModelCopyWithImpl;
@useResult
$Res call({
 String id, int installmentNumber, num amount, String dueDate, bool isPaid, String paidAt, String status
});




}
/// @nodoc
class _$PaidInstallmentModelCopyWithImpl<$Res>
    implements $PaidInstallmentModelCopyWith<$Res> {
  _$PaidInstallmentModelCopyWithImpl(this._self, this._then);

  final PaidInstallmentModel _self;
  final $Res Function(PaidInstallmentModel) _then;

/// Create a copy of PaidInstallmentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? installmentNumber = null,Object? amount = null,Object? dueDate = null,Object? isPaid = null,Object? paidAt = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,installmentNumber: null == installmentNumber ? _self.installmentNumber : installmentNumber // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,dueDate: null == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String,isPaid: null == isPaid ? _self.isPaid : isPaid // ignore: cast_nullable_to_non_nullable
as bool,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PaidInstallmentModel].
extension PaidInstallmentModelPatterns on PaidInstallmentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaidInstallmentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaidInstallmentModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaidInstallmentModel value)  $default,){
final _that = this;
switch (_that) {
case _PaidInstallmentModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaidInstallmentModel value)?  $default,){
final _that = this;
switch (_that) {
case _PaidInstallmentModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int installmentNumber,  num amount,  String dueDate,  bool isPaid,  String paidAt,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaidInstallmentModel() when $default != null:
return $default(_that.id,_that.installmentNumber,_that.amount,_that.dueDate,_that.isPaid,_that.paidAt,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int installmentNumber,  num amount,  String dueDate,  bool isPaid,  String paidAt,  String status)  $default,) {final _that = this;
switch (_that) {
case _PaidInstallmentModel():
return $default(_that.id,_that.installmentNumber,_that.amount,_that.dueDate,_that.isPaid,_that.paidAt,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int installmentNumber,  num amount,  String dueDate,  bool isPaid,  String paidAt,  String status)?  $default,) {final _that = this;
switch (_that) {
case _PaidInstallmentModel() when $default != null:
return $default(_that.id,_that.installmentNumber,_that.amount,_that.dueDate,_that.isPaid,_that.paidAt,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _PaidInstallmentModel implements PaidInstallmentModel {
  const _PaidInstallmentModel({this.id = '', this.installmentNumber = 0, this.amount = 0, this.dueDate = '', this.isPaid = false, this.paidAt = '', this.status = ''});
  

@override@JsonKey() final  String id;
@override@JsonKey() final  int installmentNumber;
@override@JsonKey() final  num amount;
@override@JsonKey() final  String dueDate;
@override@JsonKey() final  bool isPaid;
@override@JsonKey() final  String paidAt;
@override@JsonKey() final  String status;

/// Create a copy of PaidInstallmentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaidInstallmentModelCopyWith<_PaidInstallmentModel> get copyWith => __$PaidInstallmentModelCopyWithImpl<_PaidInstallmentModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaidInstallmentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.installmentNumber, installmentNumber) || other.installmentNumber == installmentNumber)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.isPaid, isPaid) || other.isPaid == isPaid)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,id,installmentNumber,amount,dueDate,isPaid,paidAt,status);

@override
String toString() {
  return 'PaidInstallmentModel(id: $id, installmentNumber: $installmentNumber, amount: $amount, dueDate: $dueDate, isPaid: $isPaid, paidAt: $paidAt, status: $status)';
}


}

/// @nodoc
abstract mixin class _$PaidInstallmentModelCopyWith<$Res> implements $PaidInstallmentModelCopyWith<$Res> {
  factory _$PaidInstallmentModelCopyWith(_PaidInstallmentModel value, $Res Function(_PaidInstallmentModel) _then) = __$PaidInstallmentModelCopyWithImpl;
@override @useResult
$Res call({
 String id, int installmentNumber, num amount, String dueDate, bool isPaid, String paidAt, String status
});




}
/// @nodoc
class __$PaidInstallmentModelCopyWithImpl<$Res>
    implements _$PaidInstallmentModelCopyWith<$Res> {
  __$PaidInstallmentModelCopyWithImpl(this._self, this._then);

  final _PaidInstallmentModel _self;
  final $Res Function(_PaidInstallmentModel) _then;

/// Create a copy of PaidInstallmentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? installmentNumber = null,Object? amount = null,Object? dueDate = null,Object? isPaid = null,Object? paidAt = null,Object? status = null,}) {
  return _then(_PaidInstallmentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,installmentNumber: null == installmentNumber ? _self.installmentNumber : installmentNumber // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,dueDate: null == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String,isPaid: null == isPaid ? _self.isPaid : isPaid // ignore: cast_nullable_to_non_nullable
as bool,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
