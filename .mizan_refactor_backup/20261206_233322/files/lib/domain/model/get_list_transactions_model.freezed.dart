// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_list_transactions_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GetListTransactionsModel {

 String get id; String get contactId; String get contactName; String get type; num get amount; String get paymentMethod; String get transactionDate; bool get isInstallment; String get createdAt;
/// Create a copy of GetListTransactionsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetListTransactionsModelCopyWith<GetListTransactionsModel> get copyWith => _$GetListTransactionsModelCopyWithImpl<GetListTransactionsModel>(this as GetListTransactionsModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetListTransactionsModel&&(identical(other.id, id) || other.id == id)&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate)&&(identical(other.isInstallment, isInstallment) || other.isInstallment == isInstallment)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,contactId,contactName,type,amount,paymentMethod,transactionDate,isInstallment,createdAt);

@override
String toString() {
  return 'GetListTransactionsModel(id: $id, contactId: $contactId, contactName: $contactName, type: $type, amount: $amount, paymentMethod: $paymentMethod, transactionDate: $transactionDate, isInstallment: $isInstallment, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $GetListTransactionsModelCopyWith<$Res>  {
  factory $GetListTransactionsModelCopyWith(GetListTransactionsModel value, $Res Function(GetListTransactionsModel) _then) = _$GetListTransactionsModelCopyWithImpl;
@useResult
$Res call({
 String id, String contactId, String contactName, String type, num amount, String paymentMethod, String transactionDate, bool isInstallment, String createdAt
});




}
/// @nodoc
class _$GetListTransactionsModelCopyWithImpl<$Res>
    implements $GetListTransactionsModelCopyWith<$Res> {
  _$GetListTransactionsModelCopyWithImpl(this._self, this._then);

  final GetListTransactionsModel _self;
  final $Res Function(GetListTransactionsModel) _then;

/// Create a copy of GetListTransactionsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? contactId = null,Object? contactName = null,Object? type = null,Object? amount = null,Object? paymentMethod = null,Object? transactionDate = null,Object? isInstallment = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,contactId: null == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String,contactName: null == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as String,isInstallment: null == isInstallment ? _self.isInstallment : isInstallment // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GetListTransactionsModel].
extension GetListTransactionsModelPatterns on GetListTransactionsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetListTransactionsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetListTransactionsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetListTransactionsModel value)  $default,){
final _that = this;
switch (_that) {
case _GetListTransactionsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetListTransactionsModel value)?  $default,){
final _that = this;
switch (_that) {
case _GetListTransactionsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String contactId,  String contactName,  String type,  num amount,  String paymentMethod,  String transactionDate,  bool isInstallment,  String createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetListTransactionsModel() when $default != null:
return $default(_that.id,_that.contactId,_that.contactName,_that.type,_that.amount,_that.paymentMethod,_that.transactionDate,_that.isInstallment,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String contactId,  String contactName,  String type,  num amount,  String paymentMethod,  String transactionDate,  bool isInstallment,  String createdAt)  $default,) {final _that = this;
switch (_that) {
case _GetListTransactionsModel():
return $default(_that.id,_that.contactId,_that.contactName,_that.type,_that.amount,_that.paymentMethod,_that.transactionDate,_that.isInstallment,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String contactId,  String contactName,  String type,  num amount,  String paymentMethod,  String transactionDate,  bool isInstallment,  String createdAt)?  $default,) {final _that = this;
switch (_that) {
case _GetListTransactionsModel() when $default != null:
return $default(_that.id,_that.contactId,_that.contactName,_that.type,_that.amount,_that.paymentMethod,_that.transactionDate,_that.isInstallment,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _GetListTransactionsModel implements GetListTransactionsModel {
  const _GetListTransactionsModel({this.id = '', this.contactId = '', this.contactName = '', this.type = '', this.amount = 0, this.paymentMethod = '', this.transactionDate = '', this.isInstallment = false, this.createdAt = ''});
  

@override@JsonKey() final  String id;
@override@JsonKey() final  String contactId;
@override@JsonKey() final  String contactName;
@override@JsonKey() final  String type;
@override@JsonKey() final  num amount;
@override@JsonKey() final  String paymentMethod;
@override@JsonKey() final  String transactionDate;
@override@JsonKey() final  bool isInstallment;
@override@JsonKey() final  String createdAt;

/// Create a copy of GetListTransactionsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetListTransactionsModelCopyWith<_GetListTransactionsModel> get copyWith => __$GetListTransactionsModelCopyWithImpl<_GetListTransactionsModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetListTransactionsModel&&(identical(other.id, id) || other.id == id)&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate)&&(identical(other.isInstallment, isInstallment) || other.isInstallment == isInstallment)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,contactId,contactName,type,amount,paymentMethod,transactionDate,isInstallment,createdAt);

@override
String toString() {
  return 'GetListTransactionsModel(id: $id, contactId: $contactId, contactName: $contactName, type: $type, amount: $amount, paymentMethod: $paymentMethod, transactionDate: $transactionDate, isInstallment: $isInstallment, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$GetListTransactionsModelCopyWith<$Res> implements $GetListTransactionsModelCopyWith<$Res> {
  factory _$GetListTransactionsModelCopyWith(_GetListTransactionsModel value, $Res Function(_GetListTransactionsModel) _then) = __$GetListTransactionsModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String contactId, String contactName, String type, num amount, String paymentMethod, String transactionDate, bool isInstallment, String createdAt
});




}
/// @nodoc
class __$GetListTransactionsModelCopyWithImpl<$Res>
    implements _$GetListTransactionsModelCopyWith<$Res> {
  __$GetListTransactionsModelCopyWithImpl(this._self, this._then);

  final _GetListTransactionsModel _self;
  final $Res Function(_GetListTransactionsModel) _then;

/// Create a copy of GetListTransactionsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? contactId = null,Object? contactName = null,Object? type = null,Object? amount = null,Object? paymentMethod = null,Object? transactionDate = null,Object? isInstallment = null,Object? createdAt = null,}) {
  return _then(_GetListTransactionsModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,contactId: null == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String,contactName: null == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as String,isInstallment: null == isInstallment ? _self.isInstallment : isInstallment // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$GetListTransactionsPage {

 List<GetListTransactionsModel> get items; int get totalCount; int get page; int get pageSize; int get totalPages;
/// Create a copy of GetListTransactionsPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetListTransactionsPageCopyWith<GetListTransactionsPage> get copyWith => _$GetListTransactionsPageCopyWithImpl<GetListTransactionsPage>(this as GetListTransactionsPage, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetListTransactionsPage&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),totalCount,page,pageSize,totalPages);

@override
String toString() {
  return 'GetListTransactionsPage(items: $items, totalCount: $totalCount, page: $page, pageSize: $pageSize, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class $GetListTransactionsPageCopyWith<$Res>  {
  factory $GetListTransactionsPageCopyWith(GetListTransactionsPage value, $Res Function(GetListTransactionsPage) _then) = _$GetListTransactionsPageCopyWithImpl;
@useResult
$Res call({
 List<GetListTransactionsModel> items, int totalCount, int page, int pageSize, int totalPages
});




}
/// @nodoc
class _$GetListTransactionsPageCopyWithImpl<$Res>
    implements $GetListTransactionsPageCopyWith<$Res> {
  _$GetListTransactionsPageCopyWithImpl(this._self, this._then);

  final GetListTransactionsPage _self;
  final $Res Function(GetListTransactionsPage) _then;

/// Create a copy of GetListTransactionsPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? totalCount = null,Object? page = null,Object? pageSize = null,Object? totalPages = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<GetListTransactionsModel>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GetListTransactionsPage].
extension GetListTransactionsPagePatterns on GetListTransactionsPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetListTransactionsPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetListTransactionsPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetListTransactionsPage value)  $default,){
final _that = this;
switch (_that) {
case _GetListTransactionsPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetListTransactionsPage value)?  $default,){
final _that = this;
switch (_that) {
case _GetListTransactionsPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<GetListTransactionsModel> items,  int totalCount,  int page,  int pageSize,  int totalPages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetListTransactionsPage() when $default != null:
return $default(_that.items,_that.totalCount,_that.page,_that.pageSize,_that.totalPages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<GetListTransactionsModel> items,  int totalCount,  int page,  int pageSize,  int totalPages)  $default,) {final _that = this;
switch (_that) {
case _GetListTransactionsPage():
return $default(_that.items,_that.totalCount,_that.page,_that.pageSize,_that.totalPages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<GetListTransactionsModel> items,  int totalCount,  int page,  int pageSize,  int totalPages)?  $default,) {final _that = this;
switch (_that) {
case _GetListTransactionsPage() when $default != null:
return $default(_that.items,_that.totalCount,_that.page,_that.pageSize,_that.totalPages);case _:
  return null;

}
}

}

/// @nodoc


class _GetListTransactionsPage extends GetListTransactionsPage {
  const _GetListTransactionsPage({final  List<GetListTransactionsModel> items = const <GetListTransactionsModel>[], this.totalCount = 0, this.page = 1, this.pageSize = 20, this.totalPages = 1}): _items = items,super._();
  

 final  List<GetListTransactionsModel> _items;
@override@JsonKey() List<GetListTransactionsModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int totalCount;
@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int totalPages;

/// Create a copy of GetListTransactionsPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetListTransactionsPageCopyWith<_GetListTransactionsPage> get copyWith => __$GetListTransactionsPageCopyWithImpl<_GetListTransactionsPage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetListTransactionsPage&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),totalCount,page,pageSize,totalPages);

@override
String toString() {
  return 'GetListTransactionsPage(items: $items, totalCount: $totalCount, page: $page, pageSize: $pageSize, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class _$GetListTransactionsPageCopyWith<$Res> implements $GetListTransactionsPageCopyWith<$Res> {
  factory _$GetListTransactionsPageCopyWith(_GetListTransactionsPage value, $Res Function(_GetListTransactionsPage) _then) = __$GetListTransactionsPageCopyWithImpl;
@override @useResult
$Res call({
 List<GetListTransactionsModel> items, int totalCount, int page, int pageSize, int totalPages
});




}
/// @nodoc
class __$GetListTransactionsPageCopyWithImpl<$Res>
    implements _$GetListTransactionsPageCopyWith<$Res> {
  __$GetListTransactionsPageCopyWithImpl(this._self, this._then);

  final _GetListTransactionsPage _self;
  final $Res Function(_GetListTransactionsPage) _then;

/// Create a copy of GetListTransactionsPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? totalCount = null,Object? page = null,Object? pageSize = null,Object? totalPages = null,}) {
  return _then(_GetListTransactionsPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<GetListTransactionsModel>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
