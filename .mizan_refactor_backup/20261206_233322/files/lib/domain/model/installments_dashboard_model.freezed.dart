// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'installments_dashboard_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DashboardInstallmentModel {

 String get installmentId; num get amount; String get dueDate; bool get isPaid; String get paidAt;// "" when null
 String get status;// "Paid" | "Pending" | "Overdue" ...
 int get daysOverdue;
/// Create a copy of DashboardInstallmentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardInstallmentModelCopyWith<DashboardInstallmentModel> get copyWith => _$DashboardInstallmentModelCopyWithImpl<DashboardInstallmentModel>(this as DashboardInstallmentModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardInstallmentModel&&(identical(other.installmentId, installmentId) || other.installmentId == installmentId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.isPaid, isPaid) || other.isPaid == isPaid)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.daysOverdue, daysOverdue) || other.daysOverdue == daysOverdue));
}


@override
int get hashCode => Object.hash(runtimeType,installmentId,amount,dueDate,isPaid,paidAt,status,daysOverdue);

@override
String toString() {
  return 'DashboardInstallmentModel(installmentId: $installmentId, amount: $amount, dueDate: $dueDate, isPaid: $isPaid, paidAt: $paidAt, status: $status, daysOverdue: $daysOverdue)';
}


}

/// @nodoc
abstract mixin class $DashboardInstallmentModelCopyWith<$Res>  {
  factory $DashboardInstallmentModelCopyWith(DashboardInstallmentModel value, $Res Function(DashboardInstallmentModel) _then) = _$DashboardInstallmentModelCopyWithImpl;
@useResult
$Res call({
 String installmentId, num amount, String dueDate, bool isPaid, String paidAt, String status, int daysOverdue
});




}
/// @nodoc
class _$DashboardInstallmentModelCopyWithImpl<$Res>
    implements $DashboardInstallmentModelCopyWith<$Res> {
  _$DashboardInstallmentModelCopyWithImpl(this._self, this._then);

  final DashboardInstallmentModel _self;
  final $Res Function(DashboardInstallmentModel) _then;

/// Create a copy of DashboardInstallmentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? installmentId = null,Object? amount = null,Object? dueDate = null,Object? isPaid = null,Object? paidAt = null,Object? status = null,Object? daysOverdue = null,}) {
  return _then(_self.copyWith(
installmentId: null == installmentId ? _self.installmentId : installmentId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,dueDate: null == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String,isPaid: null == isPaid ? _self.isPaid : isPaid // ignore: cast_nullable_to_non_nullable
as bool,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,daysOverdue: null == daysOverdue ? _self.daysOverdue : daysOverdue // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardInstallmentModel].
extension DashboardInstallmentModelPatterns on DashboardInstallmentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardInstallmentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardInstallmentModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardInstallmentModel value)  $default,){
final _that = this;
switch (_that) {
case _DashboardInstallmentModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardInstallmentModel value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardInstallmentModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String installmentId,  num amount,  String dueDate,  bool isPaid,  String paidAt,  String status,  int daysOverdue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardInstallmentModel() when $default != null:
return $default(_that.installmentId,_that.amount,_that.dueDate,_that.isPaid,_that.paidAt,_that.status,_that.daysOverdue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String installmentId,  num amount,  String dueDate,  bool isPaid,  String paidAt,  String status,  int daysOverdue)  $default,) {final _that = this;
switch (_that) {
case _DashboardInstallmentModel():
return $default(_that.installmentId,_that.amount,_that.dueDate,_that.isPaid,_that.paidAt,_that.status,_that.daysOverdue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String installmentId,  num amount,  String dueDate,  bool isPaid,  String paidAt,  String status,  int daysOverdue)?  $default,) {final _that = this;
switch (_that) {
case _DashboardInstallmentModel() when $default != null:
return $default(_that.installmentId,_that.amount,_that.dueDate,_that.isPaid,_that.paidAt,_that.status,_that.daysOverdue);case _:
  return null;

}
}

}

/// @nodoc


class _DashboardInstallmentModel implements DashboardInstallmentModel {
  const _DashboardInstallmentModel({this.installmentId = '', this.amount = 0, this.dueDate = '', this.isPaid = false, this.paidAt = '', this.status = '', this.daysOverdue = 0});
  

@override@JsonKey() final  String installmentId;
@override@JsonKey() final  num amount;
@override@JsonKey() final  String dueDate;
@override@JsonKey() final  bool isPaid;
@override@JsonKey() final  String paidAt;
// "" when null
@override@JsonKey() final  String status;
// "Paid" | "Pending" | "Overdue" ...
@override@JsonKey() final  int daysOverdue;

/// Create a copy of DashboardInstallmentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardInstallmentModelCopyWith<_DashboardInstallmentModel> get copyWith => __$DashboardInstallmentModelCopyWithImpl<_DashboardInstallmentModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardInstallmentModel&&(identical(other.installmentId, installmentId) || other.installmentId == installmentId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.isPaid, isPaid) || other.isPaid == isPaid)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.daysOverdue, daysOverdue) || other.daysOverdue == daysOverdue));
}


@override
int get hashCode => Object.hash(runtimeType,installmentId,amount,dueDate,isPaid,paidAt,status,daysOverdue);

@override
String toString() {
  return 'DashboardInstallmentModel(installmentId: $installmentId, amount: $amount, dueDate: $dueDate, isPaid: $isPaid, paidAt: $paidAt, status: $status, daysOverdue: $daysOverdue)';
}


}

/// @nodoc
abstract mixin class _$DashboardInstallmentModelCopyWith<$Res> implements $DashboardInstallmentModelCopyWith<$Res> {
  factory _$DashboardInstallmentModelCopyWith(_DashboardInstallmentModel value, $Res Function(_DashboardInstallmentModel) _then) = __$DashboardInstallmentModelCopyWithImpl;
@override @useResult
$Res call({
 String installmentId, num amount, String dueDate, bool isPaid, String paidAt, String status, int daysOverdue
});




}
/// @nodoc
class __$DashboardInstallmentModelCopyWithImpl<$Res>
    implements _$DashboardInstallmentModelCopyWith<$Res> {
  __$DashboardInstallmentModelCopyWithImpl(this._self, this._then);

  final _DashboardInstallmentModel _self;
  final $Res Function(_DashboardInstallmentModel) _then;

/// Create a copy of DashboardInstallmentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? installmentId = null,Object? amount = null,Object? dueDate = null,Object? isPaid = null,Object? paidAt = null,Object? status = null,Object? daysOverdue = null,}) {
  return _then(_DashboardInstallmentModel(
installmentId: null == installmentId ? _self.installmentId : installmentId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,dueDate: null == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String,isPaid: null == isPaid ? _self.isPaid : isPaid // ignore: cast_nullable_to_non_nullable
as bool,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,daysOverdue: null == daysOverdue ? _self.daysOverdue : daysOverdue // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$InstallmentPlanModel {

 String get transactionId; String get contactId; String get contactName; String get phoneNumber; num get totalAmount; num get remainingAmount; int get totalInstallmentsCount; int get paidInstallmentsCount; String get nextDueDate;// "" when all paid
 String get status;// "Overdue" | "DueToday" | "Upcoming" ...
 bool get isOverdue; bool get isDueToday; int get daysOverdue; List<DashboardInstallmentModel> get installments;
/// Create a copy of InstallmentPlanModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InstallmentPlanModelCopyWith<InstallmentPlanModel> get copyWith => _$InstallmentPlanModelCopyWithImpl<InstallmentPlanModel>(this as InstallmentPlanModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InstallmentPlanModel&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.remainingAmount, remainingAmount) || other.remainingAmount == remainingAmount)&&(identical(other.totalInstallmentsCount, totalInstallmentsCount) || other.totalInstallmentsCount == totalInstallmentsCount)&&(identical(other.paidInstallmentsCount, paidInstallmentsCount) || other.paidInstallmentsCount == paidInstallmentsCount)&&(identical(other.nextDueDate, nextDueDate) || other.nextDueDate == nextDueDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.isOverdue, isOverdue) || other.isOverdue == isOverdue)&&(identical(other.isDueToday, isDueToday) || other.isDueToday == isDueToday)&&(identical(other.daysOverdue, daysOverdue) || other.daysOverdue == daysOverdue)&&const DeepCollectionEquality().equals(other.installments, installments));
}


@override
int get hashCode => Object.hash(runtimeType,transactionId,contactId,contactName,phoneNumber,totalAmount,remainingAmount,totalInstallmentsCount,paidInstallmentsCount,nextDueDate,status,isOverdue,isDueToday,daysOverdue,const DeepCollectionEquality().hash(installments));

@override
String toString() {
  return 'InstallmentPlanModel(transactionId: $transactionId, contactId: $contactId, contactName: $contactName, phoneNumber: $phoneNumber, totalAmount: $totalAmount, remainingAmount: $remainingAmount, totalInstallmentsCount: $totalInstallmentsCount, paidInstallmentsCount: $paidInstallmentsCount, nextDueDate: $nextDueDate, status: $status, isOverdue: $isOverdue, isDueToday: $isDueToday, daysOverdue: $daysOverdue, installments: $installments)';
}


}

/// @nodoc
abstract mixin class $InstallmentPlanModelCopyWith<$Res>  {
  factory $InstallmentPlanModelCopyWith(InstallmentPlanModel value, $Res Function(InstallmentPlanModel) _then) = _$InstallmentPlanModelCopyWithImpl;
@useResult
$Res call({
 String transactionId, String contactId, String contactName, String phoneNumber, num totalAmount, num remainingAmount, int totalInstallmentsCount, int paidInstallmentsCount, String nextDueDate, String status, bool isOverdue, bool isDueToday, int daysOverdue, List<DashboardInstallmentModel> installments
});




}
/// @nodoc
class _$InstallmentPlanModelCopyWithImpl<$Res>
    implements $InstallmentPlanModelCopyWith<$Res> {
  _$InstallmentPlanModelCopyWithImpl(this._self, this._then);

  final InstallmentPlanModel _self;
  final $Res Function(InstallmentPlanModel) _then;

/// Create a copy of InstallmentPlanModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transactionId = null,Object? contactId = null,Object? contactName = null,Object? phoneNumber = null,Object? totalAmount = null,Object? remainingAmount = null,Object? totalInstallmentsCount = null,Object? paidInstallmentsCount = null,Object? nextDueDate = null,Object? status = null,Object? isOverdue = null,Object? isDueToday = null,Object? daysOverdue = null,Object? installments = null,}) {
  return _then(_self.copyWith(
transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,contactId: null == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String,contactName: null == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as num,remainingAmount: null == remainingAmount ? _self.remainingAmount : remainingAmount // ignore: cast_nullable_to_non_nullable
as num,totalInstallmentsCount: null == totalInstallmentsCount ? _self.totalInstallmentsCount : totalInstallmentsCount // ignore: cast_nullable_to_non_nullable
as int,paidInstallmentsCount: null == paidInstallmentsCount ? _self.paidInstallmentsCount : paidInstallmentsCount // ignore: cast_nullable_to_non_nullable
as int,nextDueDate: null == nextDueDate ? _self.nextDueDate : nextDueDate // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,isOverdue: null == isOverdue ? _self.isOverdue : isOverdue // ignore: cast_nullable_to_non_nullable
as bool,isDueToday: null == isDueToday ? _self.isDueToday : isDueToday // ignore: cast_nullable_to_non_nullable
as bool,daysOverdue: null == daysOverdue ? _self.daysOverdue : daysOverdue // ignore: cast_nullable_to_non_nullable
as int,installments: null == installments ? _self.installments : installments // ignore: cast_nullable_to_non_nullable
as List<DashboardInstallmentModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [InstallmentPlanModel].
extension InstallmentPlanModelPatterns on InstallmentPlanModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InstallmentPlanModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InstallmentPlanModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InstallmentPlanModel value)  $default,){
final _that = this;
switch (_that) {
case _InstallmentPlanModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InstallmentPlanModel value)?  $default,){
final _that = this;
switch (_that) {
case _InstallmentPlanModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String transactionId,  String contactId,  String contactName,  String phoneNumber,  num totalAmount,  num remainingAmount,  int totalInstallmentsCount,  int paidInstallmentsCount,  String nextDueDate,  String status,  bool isOverdue,  bool isDueToday,  int daysOverdue,  List<DashboardInstallmentModel> installments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InstallmentPlanModel() when $default != null:
return $default(_that.transactionId,_that.contactId,_that.contactName,_that.phoneNumber,_that.totalAmount,_that.remainingAmount,_that.totalInstallmentsCount,_that.paidInstallmentsCount,_that.nextDueDate,_that.status,_that.isOverdue,_that.isDueToday,_that.daysOverdue,_that.installments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String transactionId,  String contactId,  String contactName,  String phoneNumber,  num totalAmount,  num remainingAmount,  int totalInstallmentsCount,  int paidInstallmentsCount,  String nextDueDate,  String status,  bool isOverdue,  bool isDueToday,  int daysOverdue,  List<DashboardInstallmentModel> installments)  $default,) {final _that = this;
switch (_that) {
case _InstallmentPlanModel():
return $default(_that.transactionId,_that.contactId,_that.contactName,_that.phoneNumber,_that.totalAmount,_that.remainingAmount,_that.totalInstallmentsCount,_that.paidInstallmentsCount,_that.nextDueDate,_that.status,_that.isOverdue,_that.isDueToday,_that.daysOverdue,_that.installments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String transactionId,  String contactId,  String contactName,  String phoneNumber,  num totalAmount,  num remainingAmount,  int totalInstallmentsCount,  int paidInstallmentsCount,  String nextDueDate,  String status,  bool isOverdue,  bool isDueToday,  int daysOverdue,  List<DashboardInstallmentModel> installments)?  $default,) {final _that = this;
switch (_that) {
case _InstallmentPlanModel() when $default != null:
return $default(_that.transactionId,_that.contactId,_that.contactName,_that.phoneNumber,_that.totalAmount,_that.remainingAmount,_that.totalInstallmentsCount,_that.paidInstallmentsCount,_that.nextDueDate,_that.status,_that.isOverdue,_that.isDueToday,_that.daysOverdue,_that.installments);case _:
  return null;

}
}

}

/// @nodoc


class _InstallmentPlanModel extends InstallmentPlanModel {
  const _InstallmentPlanModel({this.transactionId = '', this.contactId = '', this.contactName = '', this.phoneNumber = '', this.totalAmount = 0, this.remainingAmount = 0, this.totalInstallmentsCount = 0, this.paidInstallmentsCount = 0, this.nextDueDate = '', this.status = '', this.isOverdue = false, this.isDueToday = false, this.daysOverdue = 0, final  List<DashboardInstallmentModel> installments = const <DashboardInstallmentModel>[]}): _installments = installments,super._();
  

@override@JsonKey() final  String transactionId;
@override@JsonKey() final  String contactId;
@override@JsonKey() final  String contactName;
@override@JsonKey() final  String phoneNumber;
@override@JsonKey() final  num totalAmount;
@override@JsonKey() final  num remainingAmount;
@override@JsonKey() final  int totalInstallmentsCount;
@override@JsonKey() final  int paidInstallmentsCount;
@override@JsonKey() final  String nextDueDate;
// "" when all paid
@override@JsonKey() final  String status;
// "Overdue" | "DueToday" | "Upcoming" ...
@override@JsonKey() final  bool isOverdue;
@override@JsonKey() final  bool isDueToday;
@override@JsonKey() final  int daysOverdue;
 final  List<DashboardInstallmentModel> _installments;
@override@JsonKey() List<DashboardInstallmentModel> get installments {
  if (_installments is EqualUnmodifiableListView) return _installments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_installments);
}


/// Create a copy of InstallmentPlanModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InstallmentPlanModelCopyWith<_InstallmentPlanModel> get copyWith => __$InstallmentPlanModelCopyWithImpl<_InstallmentPlanModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InstallmentPlanModel&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.remainingAmount, remainingAmount) || other.remainingAmount == remainingAmount)&&(identical(other.totalInstallmentsCount, totalInstallmentsCount) || other.totalInstallmentsCount == totalInstallmentsCount)&&(identical(other.paidInstallmentsCount, paidInstallmentsCount) || other.paidInstallmentsCount == paidInstallmentsCount)&&(identical(other.nextDueDate, nextDueDate) || other.nextDueDate == nextDueDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.isOverdue, isOverdue) || other.isOverdue == isOverdue)&&(identical(other.isDueToday, isDueToday) || other.isDueToday == isDueToday)&&(identical(other.daysOverdue, daysOverdue) || other.daysOverdue == daysOverdue)&&const DeepCollectionEquality().equals(other._installments, _installments));
}


@override
int get hashCode => Object.hash(runtimeType,transactionId,contactId,contactName,phoneNumber,totalAmount,remainingAmount,totalInstallmentsCount,paidInstallmentsCount,nextDueDate,status,isOverdue,isDueToday,daysOverdue,const DeepCollectionEquality().hash(_installments));

@override
String toString() {
  return 'InstallmentPlanModel(transactionId: $transactionId, contactId: $contactId, contactName: $contactName, phoneNumber: $phoneNumber, totalAmount: $totalAmount, remainingAmount: $remainingAmount, totalInstallmentsCount: $totalInstallmentsCount, paidInstallmentsCount: $paidInstallmentsCount, nextDueDate: $nextDueDate, status: $status, isOverdue: $isOverdue, isDueToday: $isDueToday, daysOverdue: $daysOverdue, installments: $installments)';
}


}

/// @nodoc
abstract mixin class _$InstallmentPlanModelCopyWith<$Res> implements $InstallmentPlanModelCopyWith<$Res> {
  factory _$InstallmentPlanModelCopyWith(_InstallmentPlanModel value, $Res Function(_InstallmentPlanModel) _then) = __$InstallmentPlanModelCopyWithImpl;
@override @useResult
$Res call({
 String transactionId, String contactId, String contactName, String phoneNumber, num totalAmount, num remainingAmount, int totalInstallmentsCount, int paidInstallmentsCount, String nextDueDate, String status, bool isOverdue, bool isDueToday, int daysOverdue, List<DashboardInstallmentModel> installments
});




}
/// @nodoc
class __$InstallmentPlanModelCopyWithImpl<$Res>
    implements _$InstallmentPlanModelCopyWith<$Res> {
  __$InstallmentPlanModelCopyWithImpl(this._self, this._then);

  final _InstallmentPlanModel _self;
  final $Res Function(_InstallmentPlanModel) _then;

/// Create a copy of InstallmentPlanModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transactionId = null,Object? contactId = null,Object? contactName = null,Object? phoneNumber = null,Object? totalAmount = null,Object? remainingAmount = null,Object? totalInstallmentsCount = null,Object? paidInstallmentsCount = null,Object? nextDueDate = null,Object? status = null,Object? isOverdue = null,Object? isDueToday = null,Object? daysOverdue = null,Object? installments = null,}) {
  return _then(_InstallmentPlanModel(
transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,contactId: null == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String,contactName: null == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as num,remainingAmount: null == remainingAmount ? _self.remainingAmount : remainingAmount // ignore: cast_nullable_to_non_nullable
as num,totalInstallmentsCount: null == totalInstallmentsCount ? _self.totalInstallmentsCount : totalInstallmentsCount // ignore: cast_nullable_to_non_nullable
as int,paidInstallmentsCount: null == paidInstallmentsCount ? _self.paidInstallmentsCount : paidInstallmentsCount // ignore: cast_nullable_to_non_nullable
as int,nextDueDate: null == nextDueDate ? _self.nextDueDate : nextDueDate // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,isOverdue: null == isOverdue ? _self.isOverdue : isOverdue // ignore: cast_nullable_to_non_nullable
as bool,isDueToday: null == isDueToday ? _self.isDueToday : isDueToday // ignore: cast_nullable_to_non_nullable
as bool,daysOverdue: null == daysOverdue ? _self.daysOverdue : daysOverdue // ignore: cast_nullable_to_non_nullable
as int,installments: null == installments ? _self._installments : installments // ignore: cast_nullable_to_non_nullable
as List<DashboardInstallmentModel>,
  ));
}


}

/// @nodoc
mixin _$InstallmentsDashboardModel {

 num get totalOverdueAmount; num get totalDueTodayAmount; num get totalUpcomingAmount; num get totalPaidAmount; int get totalDebtsCount; List<InstallmentPlanModel> get plans;
/// Create a copy of InstallmentsDashboardModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InstallmentsDashboardModelCopyWith<InstallmentsDashboardModel> get copyWith => _$InstallmentsDashboardModelCopyWithImpl<InstallmentsDashboardModel>(this as InstallmentsDashboardModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InstallmentsDashboardModel&&(identical(other.totalOverdueAmount, totalOverdueAmount) || other.totalOverdueAmount == totalOverdueAmount)&&(identical(other.totalDueTodayAmount, totalDueTodayAmount) || other.totalDueTodayAmount == totalDueTodayAmount)&&(identical(other.totalUpcomingAmount, totalUpcomingAmount) || other.totalUpcomingAmount == totalUpcomingAmount)&&(identical(other.totalPaidAmount, totalPaidAmount) || other.totalPaidAmount == totalPaidAmount)&&(identical(other.totalDebtsCount, totalDebtsCount) || other.totalDebtsCount == totalDebtsCount)&&const DeepCollectionEquality().equals(other.plans, plans));
}


@override
int get hashCode => Object.hash(runtimeType,totalOverdueAmount,totalDueTodayAmount,totalUpcomingAmount,totalPaidAmount,totalDebtsCount,const DeepCollectionEquality().hash(plans));

@override
String toString() {
  return 'InstallmentsDashboardModel(totalOverdueAmount: $totalOverdueAmount, totalDueTodayAmount: $totalDueTodayAmount, totalUpcomingAmount: $totalUpcomingAmount, totalPaidAmount: $totalPaidAmount, totalDebtsCount: $totalDebtsCount, plans: $plans)';
}


}

/// @nodoc
abstract mixin class $InstallmentsDashboardModelCopyWith<$Res>  {
  factory $InstallmentsDashboardModelCopyWith(InstallmentsDashboardModel value, $Res Function(InstallmentsDashboardModel) _then) = _$InstallmentsDashboardModelCopyWithImpl;
@useResult
$Res call({
 num totalOverdueAmount, num totalDueTodayAmount, num totalUpcomingAmount, num totalPaidAmount, int totalDebtsCount, List<InstallmentPlanModel> plans
});




}
/// @nodoc
class _$InstallmentsDashboardModelCopyWithImpl<$Res>
    implements $InstallmentsDashboardModelCopyWith<$Res> {
  _$InstallmentsDashboardModelCopyWithImpl(this._self, this._then);

  final InstallmentsDashboardModel _self;
  final $Res Function(InstallmentsDashboardModel) _then;

/// Create a copy of InstallmentsDashboardModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalOverdueAmount = null,Object? totalDueTodayAmount = null,Object? totalUpcomingAmount = null,Object? totalPaidAmount = null,Object? totalDebtsCount = null,Object? plans = null,}) {
  return _then(_self.copyWith(
totalOverdueAmount: null == totalOverdueAmount ? _self.totalOverdueAmount : totalOverdueAmount // ignore: cast_nullable_to_non_nullable
as num,totalDueTodayAmount: null == totalDueTodayAmount ? _self.totalDueTodayAmount : totalDueTodayAmount // ignore: cast_nullable_to_non_nullable
as num,totalUpcomingAmount: null == totalUpcomingAmount ? _self.totalUpcomingAmount : totalUpcomingAmount // ignore: cast_nullable_to_non_nullable
as num,totalPaidAmount: null == totalPaidAmount ? _self.totalPaidAmount : totalPaidAmount // ignore: cast_nullable_to_non_nullable
as num,totalDebtsCount: null == totalDebtsCount ? _self.totalDebtsCount : totalDebtsCount // ignore: cast_nullable_to_non_nullable
as int,plans: null == plans ? _self.plans : plans // ignore: cast_nullable_to_non_nullable
as List<InstallmentPlanModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [InstallmentsDashboardModel].
extension InstallmentsDashboardModelPatterns on InstallmentsDashboardModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InstallmentsDashboardModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InstallmentsDashboardModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InstallmentsDashboardModel value)  $default,){
final _that = this;
switch (_that) {
case _InstallmentsDashboardModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InstallmentsDashboardModel value)?  $default,){
final _that = this;
switch (_that) {
case _InstallmentsDashboardModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num totalOverdueAmount,  num totalDueTodayAmount,  num totalUpcomingAmount,  num totalPaidAmount,  int totalDebtsCount,  List<InstallmentPlanModel> plans)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InstallmentsDashboardModel() when $default != null:
return $default(_that.totalOverdueAmount,_that.totalDueTodayAmount,_that.totalUpcomingAmount,_that.totalPaidAmount,_that.totalDebtsCount,_that.plans);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num totalOverdueAmount,  num totalDueTodayAmount,  num totalUpcomingAmount,  num totalPaidAmount,  int totalDebtsCount,  List<InstallmentPlanModel> plans)  $default,) {final _that = this;
switch (_that) {
case _InstallmentsDashboardModel():
return $default(_that.totalOverdueAmount,_that.totalDueTodayAmount,_that.totalUpcomingAmount,_that.totalPaidAmount,_that.totalDebtsCount,_that.plans);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num totalOverdueAmount,  num totalDueTodayAmount,  num totalUpcomingAmount,  num totalPaidAmount,  int totalDebtsCount,  List<InstallmentPlanModel> plans)?  $default,) {final _that = this;
switch (_that) {
case _InstallmentsDashboardModel() when $default != null:
return $default(_that.totalOverdueAmount,_that.totalDueTodayAmount,_that.totalUpcomingAmount,_that.totalPaidAmount,_that.totalDebtsCount,_that.plans);case _:
  return null;

}
}

}

/// @nodoc


class _InstallmentsDashboardModel implements InstallmentsDashboardModel {
  const _InstallmentsDashboardModel({this.totalOverdueAmount = 0, this.totalDueTodayAmount = 0, this.totalUpcomingAmount = 0, this.totalPaidAmount = 0, this.totalDebtsCount = 0, final  List<InstallmentPlanModel> plans = const <InstallmentPlanModel>[]}): _plans = plans;
  

@override@JsonKey() final  num totalOverdueAmount;
@override@JsonKey() final  num totalDueTodayAmount;
@override@JsonKey() final  num totalUpcomingAmount;
@override@JsonKey() final  num totalPaidAmount;
@override@JsonKey() final  int totalDebtsCount;
 final  List<InstallmentPlanModel> _plans;
@override@JsonKey() List<InstallmentPlanModel> get plans {
  if (_plans is EqualUnmodifiableListView) return _plans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_plans);
}


/// Create a copy of InstallmentsDashboardModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InstallmentsDashboardModelCopyWith<_InstallmentsDashboardModel> get copyWith => __$InstallmentsDashboardModelCopyWithImpl<_InstallmentsDashboardModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InstallmentsDashboardModel&&(identical(other.totalOverdueAmount, totalOverdueAmount) || other.totalOverdueAmount == totalOverdueAmount)&&(identical(other.totalDueTodayAmount, totalDueTodayAmount) || other.totalDueTodayAmount == totalDueTodayAmount)&&(identical(other.totalUpcomingAmount, totalUpcomingAmount) || other.totalUpcomingAmount == totalUpcomingAmount)&&(identical(other.totalPaidAmount, totalPaidAmount) || other.totalPaidAmount == totalPaidAmount)&&(identical(other.totalDebtsCount, totalDebtsCount) || other.totalDebtsCount == totalDebtsCount)&&const DeepCollectionEquality().equals(other._plans, _plans));
}


@override
int get hashCode => Object.hash(runtimeType,totalOverdueAmount,totalDueTodayAmount,totalUpcomingAmount,totalPaidAmount,totalDebtsCount,const DeepCollectionEquality().hash(_plans));

@override
String toString() {
  return 'InstallmentsDashboardModel(totalOverdueAmount: $totalOverdueAmount, totalDueTodayAmount: $totalDueTodayAmount, totalUpcomingAmount: $totalUpcomingAmount, totalPaidAmount: $totalPaidAmount, totalDebtsCount: $totalDebtsCount, plans: $plans)';
}


}

/// @nodoc
abstract mixin class _$InstallmentsDashboardModelCopyWith<$Res> implements $InstallmentsDashboardModelCopyWith<$Res> {
  factory _$InstallmentsDashboardModelCopyWith(_InstallmentsDashboardModel value, $Res Function(_InstallmentsDashboardModel) _then) = __$InstallmentsDashboardModelCopyWithImpl;
@override @useResult
$Res call({
 num totalOverdueAmount, num totalDueTodayAmount, num totalUpcomingAmount, num totalPaidAmount, int totalDebtsCount, List<InstallmentPlanModel> plans
});




}
/// @nodoc
class __$InstallmentsDashboardModelCopyWithImpl<$Res>
    implements _$InstallmentsDashboardModelCopyWith<$Res> {
  __$InstallmentsDashboardModelCopyWithImpl(this._self, this._then);

  final _InstallmentsDashboardModel _self;
  final $Res Function(_InstallmentsDashboardModel) _then;

/// Create a copy of InstallmentsDashboardModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalOverdueAmount = null,Object? totalDueTodayAmount = null,Object? totalUpcomingAmount = null,Object? totalPaidAmount = null,Object? totalDebtsCount = null,Object? plans = null,}) {
  return _then(_InstallmentsDashboardModel(
totalOverdueAmount: null == totalOverdueAmount ? _self.totalOverdueAmount : totalOverdueAmount // ignore: cast_nullable_to_non_nullable
as num,totalDueTodayAmount: null == totalDueTodayAmount ? _self.totalDueTodayAmount : totalDueTodayAmount // ignore: cast_nullable_to_non_nullable
as num,totalUpcomingAmount: null == totalUpcomingAmount ? _self.totalUpcomingAmount : totalUpcomingAmount // ignore: cast_nullable_to_non_nullable
as num,totalPaidAmount: null == totalPaidAmount ? _self.totalPaidAmount : totalPaidAmount // ignore: cast_nullable_to_non_nullable
as num,totalDebtsCount: null == totalDebtsCount ? _self.totalDebtsCount : totalDebtsCount // ignore: cast_nullable_to_non_nullable
as int,plans: null == plans ? _self._plans : plans // ignore: cast_nullable_to_non_nullable
as List<InstallmentPlanModel>,
  ));
}


}

// dart format on
