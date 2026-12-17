// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationModel {

 String get id; String get type;// "InstallmentReminder" (only value in the API contract)
 String get title; String get message; String get transactionId;// "" when null
 String get installmentId;// "" when null
 bool get isRead; String get createdAt;
/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationModelCopyWith<NotificationModel> get copyWith => _$NotificationModelCopyWithImpl<NotificationModel>(this as NotificationModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.message, message) || other.message == message)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.installmentId, installmentId) || other.installmentId == installmentId)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,type,title,message,transactionId,installmentId,isRead,createdAt);

@override
String toString() {
  return 'NotificationModel(id: $id, type: $type, title: $title, message: $message, transactionId: $transactionId, installmentId: $installmentId, isRead: $isRead, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $NotificationModelCopyWith<$Res>  {
  factory $NotificationModelCopyWith(NotificationModel value, $Res Function(NotificationModel) _then) = _$NotificationModelCopyWithImpl;
@useResult
$Res call({
 String id, String type, String title, String message, String transactionId, String installmentId, bool isRead, String createdAt
});




}
/// @nodoc
class _$NotificationModelCopyWithImpl<$Res>
    implements $NotificationModelCopyWith<$Res> {
  _$NotificationModelCopyWithImpl(this._self, this._then);

  final NotificationModel _self;
  final $Res Function(NotificationModel) _then;

/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? title = null,Object? message = null,Object? transactionId = null,Object? installmentId = null,Object? isRead = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,installmentId: null == installmentId ? _self.installmentId : installmentId // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationModel].
extension NotificationModelPatterns on NotificationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationModel value)  $default,){
final _that = this;
switch (_that) {
case _NotificationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationModel value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String type,  String title,  String message,  String transactionId,  String installmentId,  bool isRead,  String createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationModel() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.message,_that.transactionId,_that.installmentId,_that.isRead,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String type,  String title,  String message,  String transactionId,  String installmentId,  bool isRead,  String createdAt)  $default,) {final _that = this;
switch (_that) {
case _NotificationModel():
return $default(_that.id,_that.type,_that.title,_that.message,_that.transactionId,_that.installmentId,_that.isRead,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String type,  String title,  String message,  String transactionId,  String installmentId,  bool isRead,  String createdAt)?  $default,) {final _that = this;
switch (_that) {
case _NotificationModel() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.message,_that.transactionId,_that.installmentId,_that.isRead,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationModel implements NotificationModel {
  const _NotificationModel({this.id = '', this.type = '', this.title = '', this.message = '', this.transactionId = '', this.installmentId = '', this.isRead = false, this.createdAt = ''});
  

@override@JsonKey() final  String id;
@override@JsonKey() final  String type;
// "InstallmentReminder" (only value in the API contract)
@override@JsonKey() final  String title;
@override@JsonKey() final  String message;
@override@JsonKey() final  String transactionId;
// "" when null
@override@JsonKey() final  String installmentId;
// "" when null
@override@JsonKey() final  bool isRead;
@override@JsonKey() final  String createdAt;

/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationModelCopyWith<_NotificationModel> get copyWith => __$NotificationModelCopyWithImpl<_NotificationModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.message, message) || other.message == message)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.installmentId, installmentId) || other.installmentId == installmentId)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,type,title,message,transactionId,installmentId,isRead,createdAt);

@override
String toString() {
  return 'NotificationModel(id: $id, type: $type, title: $title, message: $message, transactionId: $transactionId, installmentId: $installmentId, isRead: $isRead, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$NotificationModelCopyWith<$Res> implements $NotificationModelCopyWith<$Res> {
  factory _$NotificationModelCopyWith(_NotificationModel value, $Res Function(_NotificationModel) _then) = __$NotificationModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, String title, String message, String transactionId, String installmentId, bool isRead, String createdAt
});




}
/// @nodoc
class __$NotificationModelCopyWithImpl<$Res>
    implements _$NotificationModelCopyWith<$Res> {
  __$NotificationModelCopyWithImpl(this._self, this._then);

  final _NotificationModel _self;
  final $Res Function(_NotificationModel) _then;

/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? title = null,Object? message = null,Object? transactionId = null,Object? installmentId = null,Object? isRead = null,Object? createdAt = null,}) {
  return _then(_NotificationModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,installmentId: null == installmentId ? _self.installmentId : installmentId // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$NotificationsPage {

 List<NotificationModel> get items; int get page; int get pageSize; int get totalCount; int get totalPages; bool get hasNextPage;
/// Create a copy of NotificationsPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationsPageCopyWith<NotificationsPage> get copyWith => _$NotificationsPageCopyWithImpl<NotificationsPage>(this as NotificationsPage, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsPage&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.hasNextPage, hasNextPage) || other.hasNextPage == hasNextPage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),page,pageSize,totalCount,totalPages,hasNextPage);

@override
String toString() {
  return 'NotificationsPage(items: $items, page: $page, pageSize: $pageSize, totalCount: $totalCount, totalPages: $totalPages, hasNextPage: $hasNextPage)';
}


}

/// @nodoc
abstract mixin class $NotificationsPageCopyWith<$Res>  {
  factory $NotificationsPageCopyWith(NotificationsPage value, $Res Function(NotificationsPage) _then) = _$NotificationsPageCopyWithImpl;
@useResult
$Res call({
 List<NotificationModel> items, int page, int pageSize, int totalCount, int totalPages, bool hasNextPage
});




}
/// @nodoc
class _$NotificationsPageCopyWithImpl<$Res>
    implements $NotificationsPageCopyWith<$Res> {
  _$NotificationsPageCopyWithImpl(this._self, this._then);

  final NotificationsPage _self;
  final $Res Function(NotificationsPage) _then;

/// Create a copy of NotificationsPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? pageSize = null,Object? totalCount = null,Object? totalPages = null,Object? hasNextPage = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<NotificationModel>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,hasNextPage: null == hasNextPage ? _self.hasNextPage : hasNextPage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationsPage].
extension NotificationsPagePatterns on NotificationsPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationsPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationsPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationsPage value)  $default,){
final _that = this;
switch (_that) {
case _NotificationsPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationsPage value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationsPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<NotificationModel> items,  int page,  int pageSize,  int totalCount,  int totalPages,  bool hasNextPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationsPage() when $default != null:
return $default(_that.items,_that.page,_that.pageSize,_that.totalCount,_that.totalPages,_that.hasNextPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<NotificationModel> items,  int page,  int pageSize,  int totalCount,  int totalPages,  bool hasNextPage)  $default,) {final _that = this;
switch (_that) {
case _NotificationsPage():
return $default(_that.items,_that.page,_that.pageSize,_that.totalCount,_that.totalPages,_that.hasNextPage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<NotificationModel> items,  int page,  int pageSize,  int totalCount,  int totalPages,  bool hasNextPage)?  $default,) {final _that = this;
switch (_that) {
case _NotificationsPage() when $default != null:
return $default(_that.items,_that.page,_that.pageSize,_that.totalCount,_that.totalPages,_that.hasNextPage);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationsPage implements NotificationsPage {
  const _NotificationsPage({final  List<NotificationModel> items = const <NotificationModel>[], this.page = 1, this.pageSize = 20, this.totalCount = 0, this.totalPages = 1, this.hasNextPage = false}): _items = items;
  

 final  List<NotificationModel> _items;
@override@JsonKey() List<NotificationModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int totalCount;
@override@JsonKey() final  int totalPages;
@override@JsonKey() final  bool hasNextPage;

/// Create a copy of NotificationsPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationsPageCopyWith<_NotificationsPage> get copyWith => __$NotificationsPageCopyWithImpl<_NotificationsPage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationsPage&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.hasNextPage, hasNextPage) || other.hasNextPage == hasNextPage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,pageSize,totalCount,totalPages,hasNextPage);

@override
String toString() {
  return 'NotificationsPage(items: $items, page: $page, pageSize: $pageSize, totalCount: $totalCount, totalPages: $totalPages, hasNextPage: $hasNextPage)';
}


}

/// @nodoc
abstract mixin class _$NotificationsPageCopyWith<$Res> implements $NotificationsPageCopyWith<$Res> {
  factory _$NotificationsPageCopyWith(_NotificationsPage value, $Res Function(_NotificationsPage) _then) = __$NotificationsPageCopyWithImpl;
@override @useResult
$Res call({
 List<NotificationModel> items, int page, int pageSize, int totalCount, int totalPages, bool hasNextPage
});




}
/// @nodoc
class __$NotificationsPageCopyWithImpl<$Res>
    implements _$NotificationsPageCopyWith<$Res> {
  __$NotificationsPageCopyWithImpl(this._self, this._then);

  final _NotificationsPage _self;
  final $Res Function(_NotificationsPage) _then;

/// Create a copy of NotificationsPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? pageSize = null,Object? totalCount = null,Object? totalPages = null,Object? hasNextPage = null,}) {
  return _then(_NotificationsPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<NotificationModel>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,hasNextPage: null == hasNextPage ? _self.hasNextPage : hasNextPage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$NotificationReadStatus {

 String get id; bool get isRead;
/// Create a copy of NotificationReadStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationReadStatusCopyWith<NotificationReadStatus> get copyWith => _$NotificationReadStatusCopyWithImpl<NotificationReadStatus>(this as NotificationReadStatus, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationReadStatus&&(identical(other.id, id) || other.id == id)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}


@override
int get hashCode => Object.hash(runtimeType,id,isRead);

@override
String toString() {
  return 'NotificationReadStatus(id: $id, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class $NotificationReadStatusCopyWith<$Res>  {
  factory $NotificationReadStatusCopyWith(NotificationReadStatus value, $Res Function(NotificationReadStatus) _then) = _$NotificationReadStatusCopyWithImpl;
@useResult
$Res call({
 String id, bool isRead
});




}
/// @nodoc
class _$NotificationReadStatusCopyWithImpl<$Res>
    implements $NotificationReadStatusCopyWith<$Res> {
  _$NotificationReadStatusCopyWithImpl(this._self, this._then);

  final NotificationReadStatus _self;
  final $Res Function(NotificationReadStatus) _then;

/// Create a copy of NotificationReadStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? isRead = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationReadStatus].
extension NotificationReadStatusPatterns on NotificationReadStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationReadStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationReadStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationReadStatus value)  $default,){
final _that = this;
switch (_that) {
case _NotificationReadStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationReadStatus value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationReadStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  bool isRead)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationReadStatus() when $default != null:
return $default(_that.id,_that.isRead);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  bool isRead)  $default,) {final _that = this;
switch (_that) {
case _NotificationReadStatus():
return $default(_that.id,_that.isRead);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  bool isRead)?  $default,) {final _that = this;
switch (_that) {
case _NotificationReadStatus() when $default != null:
return $default(_that.id,_that.isRead);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationReadStatus implements NotificationReadStatus {
  const _NotificationReadStatus({this.id = '', this.isRead = false});
  

@override@JsonKey() final  String id;
@override@JsonKey() final  bool isRead;

/// Create a copy of NotificationReadStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationReadStatusCopyWith<_NotificationReadStatus> get copyWith => __$NotificationReadStatusCopyWithImpl<_NotificationReadStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationReadStatus&&(identical(other.id, id) || other.id == id)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}


@override
int get hashCode => Object.hash(runtimeType,id,isRead);

@override
String toString() {
  return 'NotificationReadStatus(id: $id, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class _$NotificationReadStatusCopyWith<$Res> implements $NotificationReadStatusCopyWith<$Res> {
  factory _$NotificationReadStatusCopyWith(_NotificationReadStatus value, $Res Function(_NotificationReadStatus) _then) = __$NotificationReadStatusCopyWithImpl;
@override @useResult
$Res call({
 String id, bool isRead
});




}
/// @nodoc
class __$NotificationReadStatusCopyWithImpl<$Res>
    implements _$NotificationReadStatusCopyWith<$Res> {
  __$NotificationReadStatusCopyWithImpl(this._self, this._then);

  final _NotificationReadStatus _self;
  final $Res Function(_NotificationReadStatus) _then;

/// Create a copy of NotificationReadStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isRead = null,}) {
  return _then(_NotificationReadStatus(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$RemindersScanResult {

 int get remindersProcessed; String get timestamp;
/// Create a copy of RemindersScanResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemindersScanResultCopyWith<RemindersScanResult> get copyWith => _$RemindersScanResultCopyWithImpl<RemindersScanResult>(this as RemindersScanResult, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemindersScanResult&&(identical(other.remindersProcessed, remindersProcessed) || other.remindersProcessed == remindersProcessed)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode => Object.hash(runtimeType,remindersProcessed,timestamp);

@override
String toString() {
  return 'RemindersScanResult(remindersProcessed: $remindersProcessed, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class $RemindersScanResultCopyWith<$Res>  {
  factory $RemindersScanResultCopyWith(RemindersScanResult value, $Res Function(RemindersScanResult) _then) = _$RemindersScanResultCopyWithImpl;
@useResult
$Res call({
 int remindersProcessed, String timestamp
});




}
/// @nodoc
class _$RemindersScanResultCopyWithImpl<$Res>
    implements $RemindersScanResultCopyWith<$Res> {
  _$RemindersScanResultCopyWithImpl(this._self, this._then);

  final RemindersScanResult _self;
  final $Res Function(RemindersScanResult) _then;

/// Create a copy of RemindersScanResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? remindersProcessed = null,Object? timestamp = null,}) {
  return _then(_self.copyWith(
remindersProcessed: null == remindersProcessed ? _self.remindersProcessed : remindersProcessed // ignore: cast_nullable_to_non_nullable
as int,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RemindersScanResult].
extension RemindersScanResultPatterns on RemindersScanResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RemindersScanResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RemindersScanResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RemindersScanResult value)  $default,){
final _that = this;
switch (_that) {
case _RemindersScanResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RemindersScanResult value)?  $default,){
final _that = this;
switch (_that) {
case _RemindersScanResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int remindersProcessed,  String timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RemindersScanResult() when $default != null:
return $default(_that.remindersProcessed,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int remindersProcessed,  String timestamp)  $default,) {final _that = this;
switch (_that) {
case _RemindersScanResult():
return $default(_that.remindersProcessed,_that.timestamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int remindersProcessed,  String timestamp)?  $default,) {final _that = this;
switch (_that) {
case _RemindersScanResult() when $default != null:
return $default(_that.remindersProcessed,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc


class _RemindersScanResult implements RemindersScanResult {
  const _RemindersScanResult({this.remindersProcessed = 0, this.timestamp = ''});
  

@override@JsonKey() final  int remindersProcessed;
@override@JsonKey() final  String timestamp;

/// Create a copy of RemindersScanResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemindersScanResultCopyWith<_RemindersScanResult> get copyWith => __$RemindersScanResultCopyWithImpl<_RemindersScanResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemindersScanResult&&(identical(other.remindersProcessed, remindersProcessed) || other.remindersProcessed == remindersProcessed)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode => Object.hash(runtimeType,remindersProcessed,timestamp);

@override
String toString() {
  return 'RemindersScanResult(remindersProcessed: $remindersProcessed, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$RemindersScanResultCopyWith<$Res> implements $RemindersScanResultCopyWith<$Res> {
  factory _$RemindersScanResultCopyWith(_RemindersScanResult value, $Res Function(_RemindersScanResult) _then) = __$RemindersScanResultCopyWithImpl;
@override @useResult
$Res call({
 int remindersProcessed, String timestamp
});




}
/// @nodoc
class __$RemindersScanResultCopyWithImpl<$Res>
    implements _$RemindersScanResultCopyWith<$Res> {
  __$RemindersScanResultCopyWithImpl(this._self, this._then);

  final _RemindersScanResult _self;
  final $Res Function(_RemindersScanResult) _then;

/// Create a copy of RemindersScanResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? remindersProcessed = null,Object? timestamp = null,}) {
  return _then(_RemindersScanResult(
remindersProcessed: null == remindersProcessed ? _self.remindersProcessed : remindersProcessed // ignore: cast_nullable_to_non_nullable
as int,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
