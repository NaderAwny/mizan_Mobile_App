// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statistics_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionStatisticsModel {

 String get id; String get shopId; String get contactId; String get contactName; String get partyName; String get operationType; num get amount; String get paymentMethod; String get operationDate; String get createdAt;
/// Create a copy of TransactionStatisticsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionStatisticsModelCopyWith<TransactionStatisticsModel> get copyWith => _$TransactionStatisticsModelCopyWithImpl<TransactionStatisticsModel>(this as TransactionStatisticsModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionStatisticsModel&&(identical(other.id, id) || other.id == id)&&(identical(other.shopId, shopId) || other.shopId == shopId)&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.partyName, partyName) || other.partyName == partyName)&&(identical(other.operationType, operationType) || other.operationType == operationType)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.operationDate, operationDate) || other.operationDate == operationDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,shopId,contactId,contactName,partyName,operationType,amount,paymentMethod,operationDate,createdAt);

@override
String toString() {
  return 'TransactionStatisticsModel(id: $id, shopId: $shopId, contactId: $contactId, contactName: $contactName, partyName: $partyName, operationType: $operationType, amount: $amount, paymentMethod: $paymentMethod, operationDate: $operationDate, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $TransactionStatisticsModelCopyWith<$Res>  {
  factory $TransactionStatisticsModelCopyWith(TransactionStatisticsModel value, $Res Function(TransactionStatisticsModel) _then) = _$TransactionStatisticsModelCopyWithImpl;
@useResult
$Res call({
 String id, String shopId, String contactId, String contactName, String partyName, String operationType, num amount, String paymentMethod, String operationDate, String createdAt
});




}
/// @nodoc
class _$TransactionStatisticsModelCopyWithImpl<$Res>
    implements $TransactionStatisticsModelCopyWith<$Res> {
  _$TransactionStatisticsModelCopyWithImpl(this._self, this._then);

  final TransactionStatisticsModel _self;
  final $Res Function(TransactionStatisticsModel) _then;

/// Create a copy of TransactionStatisticsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? shopId = null,Object? contactId = null,Object? contactName = null,Object? partyName = null,Object? operationType = null,Object? amount = null,Object? paymentMethod = null,Object? operationDate = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shopId: null == shopId ? _self.shopId : shopId // ignore: cast_nullable_to_non_nullable
as String,contactId: null == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String,contactName: null == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String,partyName: null == partyName ? _self.partyName : partyName // ignore: cast_nullable_to_non_nullable
as String,operationType: null == operationType ? _self.operationType : operationType // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,operationDate: null == operationDate ? _self.operationDate : operationDate // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionStatisticsModel].
extension TransactionStatisticsModelPatterns on TransactionStatisticsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionStatisticsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionStatisticsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionStatisticsModel value)  $default,){
final _that = this;
switch (_that) {
case _TransactionStatisticsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionStatisticsModel value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionStatisticsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String shopId,  String contactId,  String contactName,  String partyName,  String operationType,  num amount,  String paymentMethod,  String operationDate,  String createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionStatisticsModel() when $default != null:
return $default(_that.id,_that.shopId,_that.contactId,_that.contactName,_that.partyName,_that.operationType,_that.amount,_that.paymentMethod,_that.operationDate,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String shopId,  String contactId,  String contactName,  String partyName,  String operationType,  num amount,  String paymentMethod,  String operationDate,  String createdAt)  $default,) {final _that = this;
switch (_that) {
case _TransactionStatisticsModel():
return $default(_that.id,_that.shopId,_that.contactId,_that.contactName,_that.partyName,_that.operationType,_that.amount,_that.paymentMethod,_that.operationDate,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String shopId,  String contactId,  String contactName,  String partyName,  String operationType,  num amount,  String paymentMethod,  String operationDate,  String createdAt)?  $default,) {final _that = this;
switch (_that) {
case _TransactionStatisticsModel() when $default != null:
return $default(_that.id,_that.shopId,_that.contactId,_that.contactName,_that.partyName,_that.operationType,_that.amount,_that.paymentMethod,_that.operationDate,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionStatisticsModel implements TransactionStatisticsModel {
  const _TransactionStatisticsModel({this.id = '', this.shopId = '', this.contactId = '', this.contactName = '', this.partyName = '', this.operationType = '', this.amount = 0, this.paymentMethod = '', this.operationDate = '', this.createdAt = ''});
  

@override@JsonKey() final  String id;
@override@JsonKey() final  String shopId;
@override@JsonKey() final  String contactId;
@override@JsonKey() final  String contactName;
@override@JsonKey() final  String partyName;
@override@JsonKey() final  String operationType;
@override@JsonKey() final  num amount;
@override@JsonKey() final  String paymentMethod;
@override@JsonKey() final  String operationDate;
@override@JsonKey() final  String createdAt;

/// Create a copy of TransactionStatisticsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionStatisticsModelCopyWith<_TransactionStatisticsModel> get copyWith => __$TransactionStatisticsModelCopyWithImpl<_TransactionStatisticsModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionStatisticsModel&&(identical(other.id, id) || other.id == id)&&(identical(other.shopId, shopId) || other.shopId == shopId)&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.partyName, partyName) || other.partyName == partyName)&&(identical(other.operationType, operationType) || other.operationType == operationType)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.operationDate, operationDate) || other.operationDate == operationDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,shopId,contactId,contactName,partyName,operationType,amount,paymentMethod,operationDate,createdAt);

@override
String toString() {
  return 'TransactionStatisticsModel(id: $id, shopId: $shopId, contactId: $contactId, contactName: $contactName, partyName: $partyName, operationType: $operationType, amount: $amount, paymentMethod: $paymentMethod, operationDate: $operationDate, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$TransactionStatisticsModelCopyWith<$Res> implements $TransactionStatisticsModelCopyWith<$Res> {
  factory _$TransactionStatisticsModelCopyWith(_TransactionStatisticsModel value, $Res Function(_TransactionStatisticsModel) _then) = __$TransactionStatisticsModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String shopId, String contactId, String contactName, String partyName, String operationType, num amount, String paymentMethod, String operationDate, String createdAt
});




}
/// @nodoc
class __$TransactionStatisticsModelCopyWithImpl<$Res>
    implements _$TransactionStatisticsModelCopyWith<$Res> {
  __$TransactionStatisticsModelCopyWithImpl(this._self, this._then);

  final _TransactionStatisticsModel _self;
  final $Res Function(_TransactionStatisticsModel) _then;

/// Create a copy of TransactionStatisticsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? shopId = null,Object? contactId = null,Object? contactName = null,Object? partyName = null,Object? operationType = null,Object? amount = null,Object? paymentMethod = null,Object? operationDate = null,Object? createdAt = null,}) {
  return _then(_TransactionStatisticsModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shopId: null == shopId ? _self.shopId : shopId // ignore: cast_nullable_to_non_nullable
as String,contactId: null == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String,contactName: null == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String,partyName: null == partyName ? _self.partyName : partyName // ignore: cast_nullable_to_non_nullable
as String,operationType: null == operationType ? _self.operationType : operationType // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,operationDate: null == operationDate ? _self.operationDate : operationDate // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$StatisticsPageModel {

 String get date; num get totalSales; num get totalPurchases; int get operationsCount; List<TransactionStatisticsModel> get transactions;
/// Create a copy of StatisticsPageModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticsPageModelCopyWith<StatisticsPageModel> get copyWith => _$StatisticsPageModelCopyWithImpl<StatisticsPageModel>(this as StatisticsPageModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticsPageModel&&(identical(other.date, date) || other.date == date)&&(identical(other.totalSales, totalSales) || other.totalSales == totalSales)&&(identical(other.totalPurchases, totalPurchases) || other.totalPurchases == totalPurchases)&&(identical(other.operationsCount, operationsCount) || other.operationsCount == operationsCount)&&const DeepCollectionEquality().equals(other.transactions, transactions));
}


@override
int get hashCode => Object.hash(runtimeType,date,totalSales,totalPurchases,operationsCount,const DeepCollectionEquality().hash(transactions));

@override
String toString() {
  return 'StatisticsPageModel(date: $date, totalSales: $totalSales, totalPurchases: $totalPurchases, operationsCount: $operationsCount, transactions: $transactions)';
}


}

/// @nodoc
abstract mixin class $StatisticsPageModelCopyWith<$Res>  {
  factory $StatisticsPageModelCopyWith(StatisticsPageModel value, $Res Function(StatisticsPageModel) _then) = _$StatisticsPageModelCopyWithImpl;
@useResult
$Res call({
 String date, num totalSales, num totalPurchases, int operationsCount, List<TransactionStatisticsModel> transactions
});




}
/// @nodoc
class _$StatisticsPageModelCopyWithImpl<$Res>
    implements $StatisticsPageModelCopyWith<$Res> {
  _$StatisticsPageModelCopyWithImpl(this._self, this._then);

  final StatisticsPageModel _self;
  final $Res Function(StatisticsPageModel) _then;

/// Create a copy of StatisticsPageModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? totalSales = null,Object? totalPurchases = null,Object? operationsCount = null,Object? transactions = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,totalSales: null == totalSales ? _self.totalSales : totalSales // ignore: cast_nullable_to_non_nullable
as num,totalPurchases: null == totalPurchases ? _self.totalPurchases : totalPurchases // ignore: cast_nullable_to_non_nullable
as num,operationsCount: null == operationsCount ? _self.operationsCount : operationsCount // ignore: cast_nullable_to_non_nullable
as int,transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionStatisticsModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [StatisticsPageModel].
extension StatisticsPageModelPatterns on StatisticsPageModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatisticsPageModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatisticsPageModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatisticsPageModel value)  $default,){
final _that = this;
switch (_that) {
case _StatisticsPageModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatisticsPageModel value)?  $default,){
final _that = this;
switch (_that) {
case _StatisticsPageModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  num totalSales,  num totalPurchases,  int operationsCount,  List<TransactionStatisticsModel> transactions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatisticsPageModel() when $default != null:
return $default(_that.date,_that.totalSales,_that.totalPurchases,_that.operationsCount,_that.transactions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  num totalSales,  num totalPurchases,  int operationsCount,  List<TransactionStatisticsModel> transactions)  $default,) {final _that = this;
switch (_that) {
case _StatisticsPageModel():
return $default(_that.date,_that.totalSales,_that.totalPurchases,_that.operationsCount,_that.transactions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  num totalSales,  num totalPurchases,  int operationsCount,  List<TransactionStatisticsModel> transactions)?  $default,) {final _that = this;
switch (_that) {
case _StatisticsPageModel() when $default != null:
return $default(_that.date,_that.totalSales,_that.totalPurchases,_that.operationsCount,_that.transactions);case _:
  return null;

}
}

}

/// @nodoc


class _StatisticsPageModel extends StatisticsPageModel {
  const _StatisticsPageModel({this.date = '', this.totalSales = 0, this.totalPurchases = 0, this.operationsCount = 0, final  List<TransactionStatisticsModel> transactions = const <TransactionStatisticsModel>[]}): _transactions = transactions,super._();
  

@override@JsonKey() final  String date;
@override@JsonKey() final  num totalSales;
@override@JsonKey() final  num totalPurchases;
@override@JsonKey() final  int operationsCount;
 final  List<TransactionStatisticsModel> _transactions;
@override@JsonKey() List<TransactionStatisticsModel> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transactions);
}


/// Create a copy of StatisticsPageModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatisticsPageModelCopyWith<_StatisticsPageModel> get copyWith => __$StatisticsPageModelCopyWithImpl<_StatisticsPageModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatisticsPageModel&&(identical(other.date, date) || other.date == date)&&(identical(other.totalSales, totalSales) || other.totalSales == totalSales)&&(identical(other.totalPurchases, totalPurchases) || other.totalPurchases == totalPurchases)&&(identical(other.operationsCount, operationsCount) || other.operationsCount == operationsCount)&&const DeepCollectionEquality().equals(other._transactions, _transactions));
}


@override
int get hashCode => Object.hash(runtimeType,date,totalSales,totalPurchases,operationsCount,const DeepCollectionEquality().hash(_transactions));

@override
String toString() {
  return 'StatisticsPageModel(date: $date, totalSales: $totalSales, totalPurchases: $totalPurchases, operationsCount: $operationsCount, transactions: $transactions)';
}


}

/// @nodoc
abstract mixin class _$StatisticsPageModelCopyWith<$Res> implements $StatisticsPageModelCopyWith<$Res> {
  factory _$StatisticsPageModelCopyWith(_StatisticsPageModel value, $Res Function(_StatisticsPageModel) _then) = __$StatisticsPageModelCopyWithImpl;
@override @useResult
$Res call({
 String date, num totalSales, num totalPurchases, int operationsCount, List<TransactionStatisticsModel> transactions
});




}
/// @nodoc
class __$StatisticsPageModelCopyWithImpl<$Res>
    implements _$StatisticsPageModelCopyWith<$Res> {
  __$StatisticsPageModelCopyWithImpl(this._self, this._then);

  final _StatisticsPageModel _self;
  final $Res Function(_StatisticsPageModel) _then;

/// Create a copy of StatisticsPageModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? totalSales = null,Object? totalPurchases = null,Object? operationsCount = null,Object? transactions = null,}) {
  return _then(_StatisticsPageModel(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,totalSales: null == totalSales ? _self.totalSales : totalSales // ignore: cast_nullable_to_non_nullable
as num,totalPurchases: null == totalPurchases ? _self.totalPurchases : totalPurchases // ignore: cast_nullable_to_non_nullable
as num,operationsCount: null == operationsCount ? _self.operationsCount : operationsCount // ignore: cast_nullable_to_non_nullable
as int,transactions: null == transactions ? _self._transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionStatisticsModel>,
  ));
}


}

// dart format on
