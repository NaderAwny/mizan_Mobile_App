// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_by_id_mode.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InstallmentbyidModel {

 String get id; int? get installmentNumber; num get amount; String get dueDate; bool get isPaid; String get status;// "Pending" | "Paid" | "Overdue"
 String get paidAt;
/// Create a copy of InstallmentbyidModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InstallmentbyidModelCopyWith<InstallmentbyidModel> get copyWith => _$InstallmentbyidModelCopyWithImpl<InstallmentbyidModel>(this as InstallmentbyidModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InstallmentbyidModel&&(identical(other.id, id) || other.id == id)&&(identical(other.installmentNumber, installmentNumber) || other.installmentNumber == installmentNumber)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.isPaid, isPaid) || other.isPaid == isPaid)&&(identical(other.status, status) || other.status == status)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,installmentNumber,amount,dueDate,isPaid,status,paidAt);

@override
String toString() {
  return 'InstallmentbyidModel(id: $id, installmentNumber: $installmentNumber, amount: $amount, dueDate: $dueDate, isPaid: $isPaid, status: $status, paidAt: $paidAt)';
}


}

/// @nodoc
abstract mixin class $InstallmentbyidModelCopyWith<$Res>  {
  factory $InstallmentbyidModelCopyWith(InstallmentbyidModel value, $Res Function(InstallmentbyidModel) _then) = _$InstallmentbyidModelCopyWithImpl;
@useResult
$Res call({
 String id, int? installmentNumber, num amount, String dueDate, bool isPaid, String status, String paidAt
});




}
/// @nodoc
class _$InstallmentbyidModelCopyWithImpl<$Res>
    implements $InstallmentbyidModelCopyWith<$Res> {
  _$InstallmentbyidModelCopyWithImpl(this._self, this._then);

  final InstallmentbyidModel _self;
  final $Res Function(InstallmentbyidModel) _then;

/// Create a copy of InstallmentbyidModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? installmentNumber = freezed,Object? amount = null,Object? dueDate = null,Object? isPaid = null,Object? status = null,Object? paidAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,installmentNumber: freezed == installmentNumber ? _self.installmentNumber : installmentNumber // ignore: cast_nullable_to_non_nullable
as int?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,dueDate: null == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String,isPaid: null == isPaid ? _self.isPaid : isPaid // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InstallmentbyidModel].
extension InstallmentbyidModelPatterns on InstallmentbyidModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InstallmentbyidModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InstallmentbyidModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InstallmentbyidModel value)  $default,){
final _that = this;
switch (_that) {
case _InstallmentbyidModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InstallmentbyidModel value)?  $default,){
final _that = this;
switch (_that) {
case _InstallmentbyidModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int? installmentNumber,  num amount,  String dueDate,  bool isPaid,  String status,  String paidAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InstallmentbyidModel() when $default != null:
return $default(_that.id,_that.installmentNumber,_that.amount,_that.dueDate,_that.isPaid,_that.status,_that.paidAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int? installmentNumber,  num amount,  String dueDate,  bool isPaid,  String status,  String paidAt)  $default,) {final _that = this;
switch (_that) {
case _InstallmentbyidModel():
return $default(_that.id,_that.installmentNumber,_that.amount,_that.dueDate,_that.isPaid,_that.status,_that.paidAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int? installmentNumber,  num amount,  String dueDate,  bool isPaid,  String status,  String paidAt)?  $default,) {final _that = this;
switch (_that) {
case _InstallmentbyidModel() when $default != null:
return $default(_that.id,_that.installmentNumber,_that.amount,_that.dueDate,_that.isPaid,_that.status,_that.paidAt);case _:
  return null;

}
}

}

/// @nodoc


class _InstallmentbyidModel implements InstallmentbyidModel {
  const _InstallmentbyidModel({this.id = '', this.installmentNumber, this.amount = 0, this.dueDate = '', this.isPaid = false, this.status = '', this.paidAt = ''});
  

@override@JsonKey() final  String id;
@override final  int? installmentNumber;
@override@JsonKey() final  num amount;
@override@JsonKey() final  String dueDate;
@override@JsonKey() final  bool isPaid;
@override@JsonKey() final  String status;
// "Pending" | "Paid" | "Overdue"
@override@JsonKey() final  String paidAt;

/// Create a copy of InstallmentbyidModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InstallmentbyidModelCopyWith<_InstallmentbyidModel> get copyWith => __$InstallmentbyidModelCopyWithImpl<_InstallmentbyidModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InstallmentbyidModel&&(identical(other.id, id) || other.id == id)&&(identical(other.installmentNumber, installmentNumber) || other.installmentNumber == installmentNumber)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.isPaid, isPaid) || other.isPaid == isPaid)&&(identical(other.status, status) || other.status == status)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,installmentNumber,amount,dueDate,isPaid,status,paidAt);

@override
String toString() {
  return 'InstallmentbyidModel(id: $id, installmentNumber: $installmentNumber, amount: $amount, dueDate: $dueDate, isPaid: $isPaid, status: $status, paidAt: $paidAt)';
}


}

/// @nodoc
abstract mixin class _$InstallmentbyidModelCopyWith<$Res> implements $InstallmentbyidModelCopyWith<$Res> {
  factory _$InstallmentbyidModelCopyWith(_InstallmentbyidModel value, $Res Function(_InstallmentbyidModel) _then) = __$InstallmentbyidModelCopyWithImpl;
@override @useResult
$Res call({
 String id, int? installmentNumber, num amount, String dueDate, bool isPaid, String status, String paidAt
});




}
/// @nodoc
class __$InstallmentbyidModelCopyWithImpl<$Res>
    implements _$InstallmentbyidModelCopyWith<$Res> {
  __$InstallmentbyidModelCopyWithImpl(this._self, this._then);

  final _InstallmentbyidModel _self;
  final $Res Function(_InstallmentbyidModel) _then;

/// Create a copy of InstallmentbyidModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? installmentNumber = freezed,Object? amount = null,Object? dueDate = null,Object? isPaid = null,Object? status = null,Object? paidAt = null,}) {
  return _then(_InstallmentbyidModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,installmentNumber: freezed == installmentNumber ? _self.installmentNumber : installmentNumber // ignore: cast_nullable_to_non_nullable
as int?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,dueDate: null == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String,isPaid: null == isPaid ? _self.isPaid : isPaid // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$TransactionbyidModel {

 String get id; String get shopId; String get contactId; String get contactName; String get partyName; String get type; num get amount; String get paymentMethod; String get transactionDate; bool get isInstallment; String get installmentPlanMode;// "Automatic" | "Custom" | ""
 String get noteType; String get noteText; bool get hasVoiceNote; List<InstallmentbyidModel> get installments; num get totalPaid; num get totalRemaining; bool get isActive; String get createdAt; String get updatedAt;
/// Create a copy of TransactionbyidModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionbyidModelCopyWith<TransactionbyidModel> get copyWith => _$TransactionbyidModelCopyWithImpl<TransactionbyidModel>(this as TransactionbyidModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionbyidModel&&(identical(other.id, id) || other.id == id)&&(identical(other.shopId, shopId) || other.shopId == shopId)&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.partyName, partyName) || other.partyName == partyName)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate)&&(identical(other.isInstallment, isInstallment) || other.isInstallment == isInstallment)&&(identical(other.installmentPlanMode, installmentPlanMode) || other.installmentPlanMode == installmentPlanMode)&&(identical(other.noteType, noteType) || other.noteType == noteType)&&(identical(other.noteText, noteText) || other.noteText == noteText)&&(identical(other.hasVoiceNote, hasVoiceNote) || other.hasVoiceNote == hasVoiceNote)&&const DeepCollectionEquality().equals(other.installments, installments)&&(identical(other.totalPaid, totalPaid) || other.totalPaid == totalPaid)&&(identical(other.totalRemaining, totalRemaining) || other.totalRemaining == totalRemaining)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,shopId,contactId,contactName,partyName,type,amount,paymentMethod,transactionDate,isInstallment,installmentPlanMode,noteType,noteText,hasVoiceNote,const DeepCollectionEquality().hash(installments),totalPaid,totalRemaining,isActive,createdAt,updatedAt]);

@override
String toString() {
  return 'TransactionbyidModel(id: $id, shopId: $shopId, contactId: $contactId, contactName: $contactName, partyName: $partyName, type: $type, amount: $amount, paymentMethod: $paymentMethod, transactionDate: $transactionDate, isInstallment: $isInstallment, installmentPlanMode: $installmentPlanMode, noteType: $noteType, noteText: $noteText, hasVoiceNote: $hasVoiceNote, installments: $installments, totalPaid: $totalPaid, totalRemaining: $totalRemaining, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $TransactionbyidModelCopyWith<$Res>  {
  factory $TransactionbyidModelCopyWith(TransactionbyidModel value, $Res Function(TransactionbyidModel) _then) = _$TransactionbyidModelCopyWithImpl;
@useResult
$Res call({
 String id, String shopId, String contactId, String contactName, String partyName, String type, num amount, String paymentMethod, String transactionDate, bool isInstallment, String installmentPlanMode, String noteType, String noteText, bool hasVoiceNote, List<InstallmentbyidModel> installments, num totalPaid, num totalRemaining, bool isActive, String createdAt, String updatedAt
});




}
/// @nodoc
class _$TransactionbyidModelCopyWithImpl<$Res>
    implements $TransactionbyidModelCopyWith<$Res> {
  _$TransactionbyidModelCopyWithImpl(this._self, this._then);

  final TransactionbyidModel _self;
  final $Res Function(TransactionbyidModel) _then;

/// Create a copy of TransactionbyidModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? shopId = null,Object? contactId = null,Object? contactName = null,Object? partyName = null,Object? type = null,Object? amount = null,Object? paymentMethod = null,Object? transactionDate = null,Object? isInstallment = null,Object? installmentPlanMode = null,Object? noteType = null,Object? noteText = null,Object? hasVoiceNote = null,Object? installments = null,Object? totalPaid = null,Object? totalRemaining = null,Object? isActive = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shopId: null == shopId ? _self.shopId : shopId // ignore: cast_nullable_to_non_nullable
as String,contactId: null == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String,contactName: null == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String,partyName: null == partyName ? _self.partyName : partyName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as String,isInstallment: null == isInstallment ? _self.isInstallment : isInstallment // ignore: cast_nullable_to_non_nullable
as bool,installmentPlanMode: null == installmentPlanMode ? _self.installmentPlanMode : installmentPlanMode // ignore: cast_nullable_to_non_nullable
as String,noteType: null == noteType ? _self.noteType : noteType // ignore: cast_nullable_to_non_nullable
as String,noteText: null == noteText ? _self.noteText : noteText // ignore: cast_nullable_to_non_nullable
as String,hasVoiceNote: null == hasVoiceNote ? _self.hasVoiceNote : hasVoiceNote // ignore: cast_nullable_to_non_nullable
as bool,installments: null == installments ? _self.installments : installments // ignore: cast_nullable_to_non_nullable
as List<InstallmentbyidModel>,totalPaid: null == totalPaid ? _self.totalPaid : totalPaid // ignore: cast_nullable_to_non_nullable
as num,totalRemaining: null == totalRemaining ? _self.totalRemaining : totalRemaining // ignore: cast_nullable_to_non_nullable
as num,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionbyidModel].
extension TransactionbyidModelPatterns on TransactionbyidModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionbyidModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionbyidModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionbyidModel value)  $default,){
final _that = this;
switch (_that) {
case _TransactionbyidModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionbyidModel value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionbyidModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String shopId,  String contactId,  String contactName,  String partyName,  String type,  num amount,  String paymentMethod,  String transactionDate,  bool isInstallment,  String installmentPlanMode,  String noteType,  String noteText,  bool hasVoiceNote,  List<InstallmentbyidModel> installments,  num totalPaid,  num totalRemaining,  bool isActive,  String createdAt,  String updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionbyidModel() when $default != null:
return $default(_that.id,_that.shopId,_that.contactId,_that.contactName,_that.partyName,_that.type,_that.amount,_that.paymentMethod,_that.transactionDate,_that.isInstallment,_that.installmentPlanMode,_that.noteType,_that.noteText,_that.hasVoiceNote,_that.installments,_that.totalPaid,_that.totalRemaining,_that.isActive,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String shopId,  String contactId,  String contactName,  String partyName,  String type,  num amount,  String paymentMethod,  String transactionDate,  bool isInstallment,  String installmentPlanMode,  String noteType,  String noteText,  bool hasVoiceNote,  List<InstallmentbyidModel> installments,  num totalPaid,  num totalRemaining,  bool isActive,  String createdAt,  String updatedAt)  $default,) {final _that = this;
switch (_that) {
case _TransactionbyidModel():
return $default(_that.id,_that.shopId,_that.contactId,_that.contactName,_that.partyName,_that.type,_that.amount,_that.paymentMethod,_that.transactionDate,_that.isInstallment,_that.installmentPlanMode,_that.noteType,_that.noteText,_that.hasVoiceNote,_that.installments,_that.totalPaid,_that.totalRemaining,_that.isActive,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String shopId,  String contactId,  String contactName,  String partyName,  String type,  num amount,  String paymentMethod,  String transactionDate,  bool isInstallment,  String installmentPlanMode,  String noteType,  String noteText,  bool hasVoiceNote,  List<InstallmentbyidModel> installments,  num totalPaid,  num totalRemaining,  bool isActive,  String createdAt,  String updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _TransactionbyidModel() when $default != null:
return $default(_that.id,_that.shopId,_that.contactId,_that.contactName,_that.partyName,_that.type,_that.amount,_that.paymentMethod,_that.transactionDate,_that.isInstallment,_that.installmentPlanMode,_that.noteType,_that.noteText,_that.hasVoiceNote,_that.installments,_that.totalPaid,_that.totalRemaining,_that.isActive,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionbyidModel extends TransactionbyidModel {
  const _TransactionbyidModel({this.id = '', this.shopId = '', this.contactId = '', this.contactName = '', this.partyName = '', this.type = '', this.amount = 0, this.paymentMethod = '', this.transactionDate = '', this.isInstallment = false, this.installmentPlanMode = '', this.noteType = '', this.noteText = '', this.hasVoiceNote = false, final  List<InstallmentbyidModel> installments = const <InstallmentbyidModel>[], this.totalPaid = 0, this.totalRemaining = 0, this.isActive = false, this.createdAt = '', this.updatedAt = ''}): _installments = installments,super._();
  

@override@JsonKey() final  String id;
@override@JsonKey() final  String shopId;
@override@JsonKey() final  String contactId;
@override@JsonKey() final  String contactName;
@override@JsonKey() final  String partyName;
@override@JsonKey() final  String type;
@override@JsonKey() final  num amount;
@override@JsonKey() final  String paymentMethod;
@override@JsonKey() final  String transactionDate;
@override@JsonKey() final  bool isInstallment;
@override@JsonKey() final  String installmentPlanMode;
// "Automatic" | "Custom" | ""
@override@JsonKey() final  String noteType;
@override@JsonKey() final  String noteText;
@override@JsonKey() final  bool hasVoiceNote;
 final  List<InstallmentbyidModel> _installments;
@override@JsonKey() List<InstallmentbyidModel> get installments {
  if (_installments is EqualUnmodifiableListView) return _installments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_installments);
}

@override@JsonKey() final  num totalPaid;
@override@JsonKey() final  num totalRemaining;
@override@JsonKey() final  bool isActive;
@override@JsonKey() final  String createdAt;
@override@JsonKey() final  String updatedAt;

/// Create a copy of TransactionbyidModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionbyidModelCopyWith<_TransactionbyidModel> get copyWith => __$TransactionbyidModelCopyWithImpl<_TransactionbyidModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionbyidModel&&(identical(other.id, id) || other.id == id)&&(identical(other.shopId, shopId) || other.shopId == shopId)&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.partyName, partyName) || other.partyName == partyName)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate)&&(identical(other.isInstallment, isInstallment) || other.isInstallment == isInstallment)&&(identical(other.installmentPlanMode, installmentPlanMode) || other.installmentPlanMode == installmentPlanMode)&&(identical(other.noteType, noteType) || other.noteType == noteType)&&(identical(other.noteText, noteText) || other.noteText == noteText)&&(identical(other.hasVoiceNote, hasVoiceNote) || other.hasVoiceNote == hasVoiceNote)&&const DeepCollectionEquality().equals(other._installments, _installments)&&(identical(other.totalPaid, totalPaid) || other.totalPaid == totalPaid)&&(identical(other.totalRemaining, totalRemaining) || other.totalRemaining == totalRemaining)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,shopId,contactId,contactName,partyName,type,amount,paymentMethod,transactionDate,isInstallment,installmentPlanMode,noteType,noteText,hasVoiceNote,const DeepCollectionEquality().hash(_installments),totalPaid,totalRemaining,isActive,createdAt,updatedAt]);

@override
String toString() {
  return 'TransactionbyidModel(id: $id, shopId: $shopId, contactId: $contactId, contactName: $contactName, partyName: $partyName, type: $type, amount: $amount, paymentMethod: $paymentMethod, transactionDate: $transactionDate, isInstallment: $isInstallment, installmentPlanMode: $installmentPlanMode, noteType: $noteType, noteText: $noteText, hasVoiceNote: $hasVoiceNote, installments: $installments, totalPaid: $totalPaid, totalRemaining: $totalRemaining, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$TransactionbyidModelCopyWith<$Res> implements $TransactionbyidModelCopyWith<$Res> {
  factory _$TransactionbyidModelCopyWith(_TransactionbyidModel value, $Res Function(_TransactionbyidModel) _then) = __$TransactionbyidModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String shopId, String contactId, String contactName, String partyName, String type, num amount, String paymentMethod, String transactionDate, bool isInstallment, String installmentPlanMode, String noteType, String noteText, bool hasVoiceNote, List<InstallmentbyidModel> installments, num totalPaid, num totalRemaining, bool isActive, String createdAt, String updatedAt
});




}
/// @nodoc
class __$TransactionbyidModelCopyWithImpl<$Res>
    implements _$TransactionbyidModelCopyWith<$Res> {
  __$TransactionbyidModelCopyWithImpl(this._self, this._then);

  final _TransactionbyidModel _self;
  final $Res Function(_TransactionbyidModel) _then;

/// Create a copy of TransactionbyidModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? shopId = null,Object? contactId = null,Object? contactName = null,Object? partyName = null,Object? type = null,Object? amount = null,Object? paymentMethod = null,Object? transactionDate = null,Object? isInstallment = null,Object? installmentPlanMode = null,Object? noteType = null,Object? noteText = null,Object? hasVoiceNote = null,Object? installments = null,Object? totalPaid = null,Object? totalRemaining = null,Object? isActive = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_TransactionbyidModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shopId: null == shopId ? _self.shopId : shopId // ignore: cast_nullable_to_non_nullable
as String,contactId: null == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String,contactName: null == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String,partyName: null == partyName ? _self.partyName : partyName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as String,isInstallment: null == isInstallment ? _self.isInstallment : isInstallment // ignore: cast_nullable_to_non_nullable
as bool,installmentPlanMode: null == installmentPlanMode ? _self.installmentPlanMode : installmentPlanMode // ignore: cast_nullable_to_non_nullable
as String,noteType: null == noteType ? _self.noteType : noteType // ignore: cast_nullable_to_non_nullable
as String,noteText: null == noteText ? _self.noteText : noteText // ignore: cast_nullable_to_non_nullable
as String,hasVoiceNote: null == hasVoiceNote ? _self.hasVoiceNote : hasVoiceNote // ignore: cast_nullable_to_non_nullable
as bool,installments: null == installments ? _self._installments : installments // ignore: cast_nullable_to_non_nullable
as List<InstallmentbyidModel>,totalPaid: null == totalPaid ? _self.totalPaid : totalPaid // ignore: cast_nullable_to_non_nullable
as num,totalRemaining: null == totalRemaining ? _self.totalRemaining : totalRemaining // ignore: cast_nullable_to_non_nullable
as num,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
