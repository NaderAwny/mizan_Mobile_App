// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'installments_history_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InstallmentHistoryItemModel {

 String get installmentId; String get transactionId; String get contactId; String get contactName; String get phoneNumber; num get amount; String get dueDate; bool get isPaid; String get paidAt;// "" when null
 String get status;// "Paid" | "Overdue" | "DueToday" | "Upcoming"
 int get daysOverdue;
/// Create a copy of InstallmentHistoryItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InstallmentHistoryItemModelCopyWith<InstallmentHistoryItemModel> get copyWith => _$InstallmentHistoryItemModelCopyWithImpl<InstallmentHistoryItemModel>(this as InstallmentHistoryItemModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InstallmentHistoryItemModel&&(identical(other.installmentId, installmentId) || other.installmentId == installmentId)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.isPaid, isPaid) || other.isPaid == isPaid)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.daysOverdue, daysOverdue) || other.daysOverdue == daysOverdue));
}


@override
int get hashCode => Object.hash(runtimeType,installmentId,transactionId,contactId,contactName,phoneNumber,amount,dueDate,isPaid,paidAt,status,daysOverdue);

@override
String toString() {
  return 'InstallmentHistoryItemModel(installmentId: $installmentId, transactionId: $transactionId, contactId: $contactId, contactName: $contactName, phoneNumber: $phoneNumber, amount: $amount, dueDate: $dueDate, isPaid: $isPaid, paidAt: $paidAt, status: $status, daysOverdue: $daysOverdue)';
}


}

/// @nodoc
abstract mixin class $InstallmentHistoryItemModelCopyWith<$Res>  {
  factory $InstallmentHistoryItemModelCopyWith(InstallmentHistoryItemModel value, $Res Function(InstallmentHistoryItemModel) _then) = _$InstallmentHistoryItemModelCopyWithImpl;
@useResult
$Res call({
 String installmentId, String transactionId, String contactId, String contactName, String phoneNumber, num amount, String dueDate, bool isPaid, String paidAt, String status, int daysOverdue
});




}
/// @nodoc
class _$InstallmentHistoryItemModelCopyWithImpl<$Res>
    implements $InstallmentHistoryItemModelCopyWith<$Res> {
  _$InstallmentHistoryItemModelCopyWithImpl(this._self, this._then);

  final InstallmentHistoryItemModel _self;
  final $Res Function(InstallmentHistoryItemModel) _then;

/// Create a copy of InstallmentHistoryItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? installmentId = null,Object? transactionId = null,Object? contactId = null,Object? contactName = null,Object? phoneNumber = null,Object? amount = null,Object? dueDate = null,Object? isPaid = null,Object? paidAt = null,Object? status = null,Object? daysOverdue = null,}) {
  return _then(_self.copyWith(
installmentId: null == installmentId ? _self.installmentId : installmentId // ignore: cast_nullable_to_non_nullable
as String,transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,contactId: null == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String,contactName: null == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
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


/// Adds pattern-matching-related methods to [InstallmentHistoryItemModel].
extension InstallmentHistoryItemModelPatterns on InstallmentHistoryItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InstallmentHistoryItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InstallmentHistoryItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InstallmentHistoryItemModel value)  $default,){
final _that = this;
switch (_that) {
case _InstallmentHistoryItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InstallmentHistoryItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _InstallmentHistoryItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String installmentId,  String transactionId,  String contactId,  String contactName,  String phoneNumber,  num amount,  String dueDate,  bool isPaid,  String paidAt,  String status,  int daysOverdue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InstallmentHistoryItemModel() when $default != null:
return $default(_that.installmentId,_that.transactionId,_that.contactId,_that.contactName,_that.phoneNumber,_that.amount,_that.dueDate,_that.isPaid,_that.paidAt,_that.status,_that.daysOverdue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String installmentId,  String transactionId,  String contactId,  String contactName,  String phoneNumber,  num amount,  String dueDate,  bool isPaid,  String paidAt,  String status,  int daysOverdue)  $default,) {final _that = this;
switch (_that) {
case _InstallmentHistoryItemModel():
return $default(_that.installmentId,_that.transactionId,_that.contactId,_that.contactName,_that.phoneNumber,_that.amount,_that.dueDate,_that.isPaid,_that.paidAt,_that.status,_that.daysOverdue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String installmentId,  String transactionId,  String contactId,  String contactName,  String phoneNumber,  num amount,  String dueDate,  bool isPaid,  String paidAt,  String status,  int daysOverdue)?  $default,) {final _that = this;
switch (_that) {
case _InstallmentHistoryItemModel() when $default != null:
return $default(_that.installmentId,_that.transactionId,_that.contactId,_that.contactName,_that.phoneNumber,_that.amount,_that.dueDate,_that.isPaid,_that.paidAt,_that.status,_that.daysOverdue);case _:
  return null;

}
}

}

/// @nodoc


class _InstallmentHistoryItemModel implements InstallmentHistoryItemModel {
  const _InstallmentHistoryItemModel({this.installmentId = '', this.transactionId = '', this.contactId = '', this.contactName = '', this.phoneNumber = '', this.amount = 0, this.dueDate = '', this.isPaid = false, this.paidAt = '', this.status = '', this.daysOverdue = 0});
  

@override@JsonKey() final  String installmentId;
@override@JsonKey() final  String transactionId;
@override@JsonKey() final  String contactId;
@override@JsonKey() final  String contactName;
@override@JsonKey() final  String phoneNumber;
@override@JsonKey() final  num amount;
@override@JsonKey() final  String dueDate;
@override@JsonKey() final  bool isPaid;
@override@JsonKey() final  String paidAt;
// "" when null
@override@JsonKey() final  String status;
// "Paid" | "Overdue" | "DueToday" | "Upcoming"
@override@JsonKey() final  int daysOverdue;

/// Create a copy of InstallmentHistoryItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InstallmentHistoryItemModelCopyWith<_InstallmentHistoryItemModel> get copyWith => __$InstallmentHistoryItemModelCopyWithImpl<_InstallmentHistoryItemModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InstallmentHistoryItemModel&&(identical(other.installmentId, installmentId) || other.installmentId == installmentId)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.isPaid, isPaid) || other.isPaid == isPaid)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.daysOverdue, daysOverdue) || other.daysOverdue == daysOverdue));
}


@override
int get hashCode => Object.hash(runtimeType,installmentId,transactionId,contactId,contactName,phoneNumber,amount,dueDate,isPaid,paidAt,status,daysOverdue);

@override
String toString() {
  return 'InstallmentHistoryItemModel(installmentId: $installmentId, transactionId: $transactionId, contactId: $contactId, contactName: $contactName, phoneNumber: $phoneNumber, amount: $amount, dueDate: $dueDate, isPaid: $isPaid, paidAt: $paidAt, status: $status, daysOverdue: $daysOverdue)';
}


}

/// @nodoc
abstract mixin class _$InstallmentHistoryItemModelCopyWith<$Res> implements $InstallmentHistoryItemModelCopyWith<$Res> {
  factory _$InstallmentHistoryItemModelCopyWith(_InstallmentHistoryItemModel value, $Res Function(_InstallmentHistoryItemModel) _then) = __$InstallmentHistoryItemModelCopyWithImpl;
@override @useResult
$Res call({
 String installmentId, String transactionId, String contactId, String contactName, String phoneNumber, num amount, String dueDate, bool isPaid, String paidAt, String status, int daysOverdue
});




}
/// @nodoc
class __$InstallmentHistoryItemModelCopyWithImpl<$Res>
    implements _$InstallmentHistoryItemModelCopyWith<$Res> {
  __$InstallmentHistoryItemModelCopyWithImpl(this._self, this._then);

  final _InstallmentHistoryItemModel _self;
  final $Res Function(_InstallmentHistoryItemModel) _then;

/// Create a copy of InstallmentHistoryItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? installmentId = null,Object? transactionId = null,Object? contactId = null,Object? contactName = null,Object? phoneNumber = null,Object? amount = null,Object? dueDate = null,Object? isPaid = null,Object? paidAt = null,Object? status = null,Object? daysOverdue = null,}) {
  return _then(_InstallmentHistoryItemModel(
installmentId: null == installmentId ? _self.installmentId : installmentId // ignore: cast_nullable_to_non_nullable
as String,transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,contactId: null == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String,contactName: null == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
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
mixin _$InstallmentsHistoryPage {

 List<InstallmentHistoryItemModel> get items; int get page; int get pageSize; int get totalCount; int get totalPages; bool get hasPreviousPage; bool get hasNextPage;
/// Create a copy of InstallmentsHistoryPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InstallmentsHistoryPageCopyWith<InstallmentsHistoryPage> get copyWith => _$InstallmentsHistoryPageCopyWithImpl<InstallmentsHistoryPage>(this as InstallmentsHistoryPage, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InstallmentsHistoryPage&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.hasPreviousPage, hasPreviousPage) || other.hasPreviousPage == hasPreviousPage)&&(identical(other.hasNextPage, hasNextPage) || other.hasNextPage == hasNextPage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),page,pageSize,totalCount,totalPages,hasPreviousPage,hasNextPage);

@override
String toString() {
  return 'InstallmentsHistoryPage(items: $items, page: $page, pageSize: $pageSize, totalCount: $totalCount, totalPages: $totalPages, hasPreviousPage: $hasPreviousPage, hasNextPage: $hasNextPage)';
}


}

/// @nodoc
abstract mixin class $InstallmentsHistoryPageCopyWith<$Res>  {
  factory $InstallmentsHistoryPageCopyWith(InstallmentsHistoryPage value, $Res Function(InstallmentsHistoryPage) _then) = _$InstallmentsHistoryPageCopyWithImpl;
@useResult
$Res call({
 List<InstallmentHistoryItemModel> items, int page, int pageSize, int totalCount, int totalPages, bool hasPreviousPage, bool hasNextPage
});




}
/// @nodoc
class _$InstallmentsHistoryPageCopyWithImpl<$Res>
    implements $InstallmentsHistoryPageCopyWith<$Res> {
  _$InstallmentsHistoryPageCopyWithImpl(this._self, this._then);

  final InstallmentsHistoryPage _self;
  final $Res Function(InstallmentsHistoryPage) _then;

/// Create a copy of InstallmentsHistoryPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? pageSize = null,Object? totalCount = null,Object? totalPages = null,Object? hasPreviousPage = null,Object? hasNextPage = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<InstallmentHistoryItemModel>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,hasPreviousPage: null == hasPreviousPage ? _self.hasPreviousPage : hasPreviousPage // ignore: cast_nullable_to_non_nullable
as bool,hasNextPage: null == hasNextPage ? _self.hasNextPage : hasNextPage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [InstallmentsHistoryPage].
extension InstallmentsHistoryPagePatterns on InstallmentsHistoryPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InstallmentsHistoryPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InstallmentsHistoryPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InstallmentsHistoryPage value)  $default,){
final _that = this;
switch (_that) {
case _InstallmentsHistoryPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InstallmentsHistoryPage value)?  $default,){
final _that = this;
switch (_that) {
case _InstallmentsHistoryPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<InstallmentHistoryItemModel> items,  int page,  int pageSize,  int totalCount,  int totalPages,  bool hasPreviousPage,  bool hasNextPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InstallmentsHistoryPage() when $default != null:
return $default(_that.items,_that.page,_that.pageSize,_that.totalCount,_that.totalPages,_that.hasPreviousPage,_that.hasNextPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<InstallmentHistoryItemModel> items,  int page,  int pageSize,  int totalCount,  int totalPages,  bool hasPreviousPage,  bool hasNextPage)  $default,) {final _that = this;
switch (_that) {
case _InstallmentsHistoryPage():
return $default(_that.items,_that.page,_that.pageSize,_that.totalCount,_that.totalPages,_that.hasPreviousPage,_that.hasNextPage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<InstallmentHistoryItemModel> items,  int page,  int pageSize,  int totalCount,  int totalPages,  bool hasPreviousPage,  bool hasNextPage)?  $default,) {final _that = this;
switch (_that) {
case _InstallmentsHistoryPage() when $default != null:
return $default(_that.items,_that.page,_that.pageSize,_that.totalCount,_that.totalPages,_that.hasPreviousPage,_that.hasNextPage);case _:
  return null;

}
}

}

/// @nodoc


class _InstallmentsHistoryPage implements InstallmentsHistoryPage {
  const _InstallmentsHistoryPage({final  List<InstallmentHistoryItemModel> items = const <InstallmentHistoryItemModel>[], this.page = 1, this.pageSize = 20, this.totalCount = 0, this.totalPages = 1, this.hasPreviousPage = false, this.hasNextPage = false}): _items = items;
  

 final  List<InstallmentHistoryItemModel> _items;
@override@JsonKey() List<InstallmentHistoryItemModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int totalCount;
@override@JsonKey() final  int totalPages;
@override@JsonKey() final  bool hasPreviousPage;
@override@JsonKey() final  bool hasNextPage;

/// Create a copy of InstallmentsHistoryPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InstallmentsHistoryPageCopyWith<_InstallmentsHistoryPage> get copyWith => __$InstallmentsHistoryPageCopyWithImpl<_InstallmentsHistoryPage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InstallmentsHistoryPage&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.hasPreviousPage, hasPreviousPage) || other.hasPreviousPage == hasPreviousPage)&&(identical(other.hasNextPage, hasNextPage) || other.hasNextPage == hasNextPage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,pageSize,totalCount,totalPages,hasPreviousPage,hasNextPage);

@override
String toString() {
  return 'InstallmentsHistoryPage(items: $items, page: $page, pageSize: $pageSize, totalCount: $totalCount, totalPages: $totalPages, hasPreviousPage: $hasPreviousPage, hasNextPage: $hasNextPage)';
}


}

/// @nodoc
abstract mixin class _$InstallmentsHistoryPageCopyWith<$Res> implements $InstallmentsHistoryPageCopyWith<$Res> {
  factory _$InstallmentsHistoryPageCopyWith(_InstallmentsHistoryPage value, $Res Function(_InstallmentsHistoryPage) _then) = __$InstallmentsHistoryPageCopyWithImpl;
@override @useResult
$Res call({
 List<InstallmentHistoryItemModel> items, int page, int pageSize, int totalCount, int totalPages, bool hasPreviousPage, bool hasNextPage
});




}
/// @nodoc
class __$InstallmentsHistoryPageCopyWithImpl<$Res>
    implements _$InstallmentsHistoryPageCopyWith<$Res> {
  __$InstallmentsHistoryPageCopyWithImpl(this._self, this._then);

  final _InstallmentsHistoryPage _self;
  final $Res Function(_InstallmentsHistoryPage) _then;

/// Create a copy of InstallmentsHistoryPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? pageSize = null,Object? totalCount = null,Object? totalPages = null,Object? hasPreviousPage = null,Object? hasNextPage = null,}) {
  return _then(_InstallmentsHistoryPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<InstallmentHistoryItemModel>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,hasPreviousPage: null == hasPreviousPage ? _self.hasPreviousPage : hasPreviousPage // ignore: cast_nullable_to_non_nullable
as bool,hasNextPage: null == hasNextPage ? _self.hasNextPage : hasNextPage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
