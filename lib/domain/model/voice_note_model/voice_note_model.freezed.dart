// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voice_note_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VoiceNoteModel {

 String get id; String get audioPath; String get operationType; String get operationTypeLabel; num get amount; String get operationDate; String get contactName; String get contactId; String get notes; String get createdAt;
/// Create a copy of VoiceNoteModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoiceNoteModelCopyWith<VoiceNoteModel> get copyWith => _$VoiceNoteModelCopyWithImpl<VoiceNoteModel>(this as VoiceNoteModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoiceNoteModel&&(identical(other.id, id) || other.id == id)&&(identical(other.audioPath, audioPath) || other.audioPath == audioPath)&&(identical(other.operationType, operationType) || other.operationType == operationType)&&(identical(other.operationTypeLabel, operationTypeLabel) || other.operationTypeLabel == operationTypeLabel)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.operationDate, operationDate) || other.operationDate == operationDate)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,audioPath,operationType,operationTypeLabel,amount,operationDate,contactName,contactId,notes,createdAt);

@override
String toString() {
  return 'VoiceNoteModel(id: $id, audioPath: $audioPath, operationType: $operationType, operationTypeLabel: $operationTypeLabel, amount: $amount, operationDate: $operationDate, contactName: $contactName, contactId: $contactId, notes: $notes, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $VoiceNoteModelCopyWith<$Res>  {
  factory $VoiceNoteModelCopyWith(VoiceNoteModel value, $Res Function(VoiceNoteModel) _then) = _$VoiceNoteModelCopyWithImpl;
@useResult
$Res call({
 String id, String audioPath, String operationType, String operationTypeLabel, num amount, String operationDate, String contactName, String contactId, String notes, String createdAt
});




}
/// @nodoc
class _$VoiceNoteModelCopyWithImpl<$Res>
    implements $VoiceNoteModelCopyWith<$Res> {
  _$VoiceNoteModelCopyWithImpl(this._self, this._then);

  final VoiceNoteModel _self;
  final $Res Function(VoiceNoteModel) _then;

/// Create a copy of VoiceNoteModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? audioPath = null,Object? operationType = null,Object? operationTypeLabel = null,Object? amount = null,Object? operationDate = null,Object? contactName = null,Object? contactId = null,Object? notes = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,audioPath: null == audioPath ? _self.audioPath : audioPath // ignore: cast_nullable_to_non_nullable
as String,operationType: null == operationType ? _self.operationType : operationType // ignore: cast_nullable_to_non_nullable
as String,operationTypeLabel: null == operationTypeLabel ? _self.operationTypeLabel : operationTypeLabel // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,operationDate: null == operationDate ? _self.operationDate : operationDate // ignore: cast_nullable_to_non_nullable
as String,contactName: null == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String,contactId: null == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VoiceNoteModel].
extension VoiceNoteModelPatterns on VoiceNoteModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VoiceNoteModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VoiceNoteModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VoiceNoteModel value)  $default,){
final _that = this;
switch (_that) {
case _VoiceNoteModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VoiceNoteModel value)?  $default,){
final _that = this;
switch (_that) {
case _VoiceNoteModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String audioPath,  String operationType,  String operationTypeLabel,  num amount,  String operationDate,  String contactName,  String contactId,  String notes,  String createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VoiceNoteModel() when $default != null:
return $default(_that.id,_that.audioPath,_that.operationType,_that.operationTypeLabel,_that.amount,_that.operationDate,_that.contactName,_that.contactId,_that.notes,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String audioPath,  String operationType,  String operationTypeLabel,  num amount,  String operationDate,  String contactName,  String contactId,  String notes,  String createdAt)  $default,) {final _that = this;
switch (_that) {
case _VoiceNoteModel():
return $default(_that.id,_that.audioPath,_that.operationType,_that.operationTypeLabel,_that.amount,_that.operationDate,_that.contactName,_that.contactId,_that.notes,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String audioPath,  String operationType,  String operationTypeLabel,  num amount,  String operationDate,  String contactName,  String contactId,  String notes,  String createdAt)?  $default,) {final _that = this;
switch (_that) {
case _VoiceNoteModel() when $default != null:
return $default(_that.id,_that.audioPath,_that.operationType,_that.operationTypeLabel,_that.amount,_that.operationDate,_that.contactName,_that.contactId,_that.notes,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _VoiceNoteModel extends VoiceNoteModel {
  const _VoiceNoteModel({this.id = '', this.audioPath = '', this.operationType = '', this.operationTypeLabel = '', this.amount = 0, this.operationDate = '', this.contactName = '', this.contactId = '', this.notes = '', this.createdAt = ''}): super._();
  

@override@JsonKey() final  String id;
@override@JsonKey() final  String audioPath;
@override@JsonKey() final  String operationType;
@override@JsonKey() final  String operationTypeLabel;
@override@JsonKey() final  num amount;
@override@JsonKey() final  String operationDate;
@override@JsonKey() final  String contactName;
@override@JsonKey() final  String contactId;
@override@JsonKey() final  String notes;
@override@JsonKey() final  String createdAt;

/// Create a copy of VoiceNoteModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoiceNoteModelCopyWith<_VoiceNoteModel> get copyWith => __$VoiceNoteModelCopyWithImpl<_VoiceNoteModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VoiceNoteModel&&(identical(other.id, id) || other.id == id)&&(identical(other.audioPath, audioPath) || other.audioPath == audioPath)&&(identical(other.operationType, operationType) || other.operationType == operationType)&&(identical(other.operationTypeLabel, operationTypeLabel) || other.operationTypeLabel == operationTypeLabel)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.operationDate, operationDate) || other.operationDate == operationDate)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,audioPath,operationType,operationTypeLabel,amount,operationDate,contactName,contactId,notes,createdAt);

@override
String toString() {
  return 'VoiceNoteModel(id: $id, audioPath: $audioPath, operationType: $operationType, operationTypeLabel: $operationTypeLabel, amount: $amount, operationDate: $operationDate, contactName: $contactName, contactId: $contactId, notes: $notes, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$VoiceNoteModelCopyWith<$Res> implements $VoiceNoteModelCopyWith<$Res> {
  factory _$VoiceNoteModelCopyWith(_VoiceNoteModel value, $Res Function(_VoiceNoteModel) _then) = __$VoiceNoteModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String audioPath, String operationType, String operationTypeLabel, num amount, String operationDate, String contactName, String contactId, String notes, String createdAt
});




}
/// @nodoc
class __$VoiceNoteModelCopyWithImpl<$Res>
    implements _$VoiceNoteModelCopyWith<$Res> {
  __$VoiceNoteModelCopyWithImpl(this._self, this._then);

  final _VoiceNoteModel _self;
  final $Res Function(_VoiceNoteModel) _then;

/// Create a copy of VoiceNoteModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? audioPath = null,Object? operationType = null,Object? operationTypeLabel = null,Object? amount = null,Object? operationDate = null,Object? contactName = null,Object? contactId = null,Object? notes = null,Object? createdAt = null,}) {
  return _then(_VoiceNoteModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,audioPath: null == audioPath ? _self.audioPath : audioPath // ignore: cast_nullable_to_non_nullable
as String,operationType: null == operationType ? _self.operationType : operationType // ignore: cast_nullable_to_non_nullable
as String,operationTypeLabel: null == operationTypeLabel ? _self.operationTypeLabel : operationTypeLabel // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,operationDate: null == operationDate ? _self.operationDate : operationDate // ignore: cast_nullable_to_non_nullable
as String,contactName: null == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String,contactId: null == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$VoiceNotesPage {

 List<VoiceNoteModel> get items; int get totalCount; int get page; int get pageSize; int get totalPages;
/// Create a copy of VoiceNotesPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoiceNotesPageCopyWith<VoiceNotesPage> get copyWith => _$VoiceNotesPageCopyWithImpl<VoiceNotesPage>(this as VoiceNotesPage, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoiceNotesPage&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),totalCount,page,pageSize,totalPages);

@override
String toString() {
  return 'VoiceNotesPage(items: $items, totalCount: $totalCount, page: $page, pageSize: $pageSize, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class $VoiceNotesPageCopyWith<$Res>  {
  factory $VoiceNotesPageCopyWith(VoiceNotesPage value, $Res Function(VoiceNotesPage) _then) = _$VoiceNotesPageCopyWithImpl;
@useResult
$Res call({
 List<VoiceNoteModel> items, int totalCount, int page, int pageSize, int totalPages
});




}
/// @nodoc
class _$VoiceNotesPageCopyWithImpl<$Res>
    implements $VoiceNotesPageCopyWith<$Res> {
  _$VoiceNotesPageCopyWithImpl(this._self, this._then);

  final VoiceNotesPage _self;
  final $Res Function(VoiceNotesPage) _then;

/// Create a copy of VoiceNotesPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? totalCount = null,Object? page = null,Object? pageSize = null,Object? totalPages = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<VoiceNoteModel>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [VoiceNotesPage].
extension VoiceNotesPagePatterns on VoiceNotesPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VoiceNotesPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VoiceNotesPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VoiceNotesPage value)  $default,){
final _that = this;
switch (_that) {
case _VoiceNotesPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VoiceNotesPage value)?  $default,){
final _that = this;
switch (_that) {
case _VoiceNotesPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<VoiceNoteModel> items,  int totalCount,  int page,  int pageSize,  int totalPages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VoiceNotesPage() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<VoiceNoteModel> items,  int totalCount,  int page,  int pageSize,  int totalPages)  $default,) {final _that = this;
switch (_that) {
case _VoiceNotesPage():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<VoiceNoteModel> items,  int totalCount,  int page,  int pageSize,  int totalPages)?  $default,) {final _that = this;
switch (_that) {
case _VoiceNotesPage() when $default != null:
return $default(_that.items,_that.totalCount,_that.page,_that.pageSize,_that.totalPages);case _:
  return null;

}
}

}

/// @nodoc


class _VoiceNotesPage extends VoiceNotesPage {
  const _VoiceNotesPage({final  List<VoiceNoteModel> items = const <VoiceNoteModel>[], this.totalCount = 0, this.page = 1, this.pageSize = 20, this.totalPages = 1}): _items = items,super._();
  

 final  List<VoiceNoteModel> _items;
@override@JsonKey() List<VoiceNoteModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int totalCount;
@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int totalPages;

/// Create a copy of VoiceNotesPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoiceNotesPageCopyWith<_VoiceNotesPage> get copyWith => __$VoiceNotesPageCopyWithImpl<_VoiceNotesPage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VoiceNotesPage&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),totalCount,page,pageSize,totalPages);

@override
String toString() {
  return 'VoiceNotesPage(items: $items, totalCount: $totalCount, page: $page, pageSize: $pageSize, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class _$VoiceNotesPageCopyWith<$Res> implements $VoiceNotesPageCopyWith<$Res> {
  factory _$VoiceNotesPageCopyWith(_VoiceNotesPage value, $Res Function(_VoiceNotesPage) _then) = __$VoiceNotesPageCopyWithImpl;
@override @useResult
$Res call({
 List<VoiceNoteModel> items, int totalCount, int page, int pageSize, int totalPages
});




}
/// @nodoc
class __$VoiceNotesPageCopyWithImpl<$Res>
    implements _$VoiceNotesPageCopyWith<$Res> {
  __$VoiceNotesPageCopyWithImpl(this._self, this._then);

  final _VoiceNotesPage _self;
  final $Res Function(_VoiceNotesPage) _then;

/// Create a copy of VoiceNotesPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? totalCount = null,Object? page = null,Object? pageSize = null,Object? totalPages = null,}) {
  return _then(_VoiceNotesPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<VoiceNoteModel>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$VoiceNoteSummaryModel {

 double get totalSales; double get totalPurchases; double get net; int get count; String get period;
/// Create a copy of VoiceNoteSummaryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoiceNoteSummaryModelCopyWith<VoiceNoteSummaryModel> get copyWith => _$VoiceNoteSummaryModelCopyWithImpl<VoiceNoteSummaryModel>(this as VoiceNoteSummaryModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoiceNoteSummaryModel&&(identical(other.totalSales, totalSales) || other.totalSales == totalSales)&&(identical(other.totalPurchases, totalPurchases) || other.totalPurchases == totalPurchases)&&(identical(other.net, net) || other.net == net)&&(identical(other.count, count) || other.count == count)&&(identical(other.period, period) || other.period == period));
}


@override
int get hashCode => Object.hash(runtimeType,totalSales,totalPurchases,net,count,period);

@override
String toString() {
  return 'VoiceNoteSummaryModel(totalSales: $totalSales, totalPurchases: $totalPurchases, net: $net, count: $count, period: $period)';
}


}

/// @nodoc
abstract mixin class $VoiceNoteSummaryModelCopyWith<$Res>  {
  factory $VoiceNoteSummaryModelCopyWith(VoiceNoteSummaryModel value, $Res Function(VoiceNoteSummaryModel) _then) = _$VoiceNoteSummaryModelCopyWithImpl;
@useResult
$Res call({
 double totalSales, double totalPurchases, double net, int count, String period
});




}
/// @nodoc
class _$VoiceNoteSummaryModelCopyWithImpl<$Res>
    implements $VoiceNoteSummaryModelCopyWith<$Res> {
  _$VoiceNoteSummaryModelCopyWithImpl(this._self, this._then);

  final VoiceNoteSummaryModel _self;
  final $Res Function(VoiceNoteSummaryModel) _then;

/// Create a copy of VoiceNoteSummaryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalSales = null,Object? totalPurchases = null,Object? net = null,Object? count = null,Object? period = null,}) {
  return _then(_self.copyWith(
totalSales: null == totalSales ? _self.totalSales : totalSales // ignore: cast_nullable_to_non_nullable
as double,totalPurchases: null == totalPurchases ? _self.totalPurchases : totalPurchases // ignore: cast_nullable_to_non_nullable
as double,net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as double,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VoiceNoteSummaryModel].
extension VoiceNoteSummaryModelPatterns on VoiceNoteSummaryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VoiceNoteSummaryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VoiceNoteSummaryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VoiceNoteSummaryModel value)  $default,){
final _that = this;
switch (_that) {
case _VoiceNoteSummaryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VoiceNoteSummaryModel value)?  $default,){
final _that = this;
switch (_that) {
case _VoiceNoteSummaryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double totalSales,  double totalPurchases,  double net,  int count,  String period)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VoiceNoteSummaryModel() when $default != null:
return $default(_that.totalSales,_that.totalPurchases,_that.net,_that.count,_that.period);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double totalSales,  double totalPurchases,  double net,  int count,  String period)  $default,) {final _that = this;
switch (_that) {
case _VoiceNoteSummaryModel():
return $default(_that.totalSales,_that.totalPurchases,_that.net,_that.count,_that.period);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double totalSales,  double totalPurchases,  double net,  int count,  String period)?  $default,) {final _that = this;
switch (_that) {
case _VoiceNoteSummaryModel() when $default != null:
return $default(_that.totalSales,_that.totalPurchases,_that.net,_that.count,_that.period);case _:
  return null;

}
}

}

/// @nodoc


class _VoiceNoteSummaryModel implements VoiceNoteSummaryModel {
  const _VoiceNoteSummaryModel({this.totalSales = 0.0, this.totalPurchases = 0.0, this.net = 0.0, this.count = 0, this.period = ''});
  

@override@JsonKey() final  double totalSales;
@override@JsonKey() final  double totalPurchases;
@override@JsonKey() final  double net;
@override@JsonKey() final  int count;
@override@JsonKey() final  String period;

/// Create a copy of VoiceNoteSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoiceNoteSummaryModelCopyWith<_VoiceNoteSummaryModel> get copyWith => __$VoiceNoteSummaryModelCopyWithImpl<_VoiceNoteSummaryModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VoiceNoteSummaryModel&&(identical(other.totalSales, totalSales) || other.totalSales == totalSales)&&(identical(other.totalPurchases, totalPurchases) || other.totalPurchases == totalPurchases)&&(identical(other.net, net) || other.net == net)&&(identical(other.count, count) || other.count == count)&&(identical(other.period, period) || other.period == period));
}


@override
int get hashCode => Object.hash(runtimeType,totalSales,totalPurchases,net,count,period);

@override
String toString() {
  return 'VoiceNoteSummaryModel(totalSales: $totalSales, totalPurchases: $totalPurchases, net: $net, count: $count, period: $period)';
}


}

/// @nodoc
abstract mixin class _$VoiceNoteSummaryModelCopyWith<$Res> implements $VoiceNoteSummaryModelCopyWith<$Res> {
  factory _$VoiceNoteSummaryModelCopyWith(_VoiceNoteSummaryModel value, $Res Function(_VoiceNoteSummaryModel) _then) = __$VoiceNoteSummaryModelCopyWithImpl;
@override @useResult
$Res call({
 double totalSales, double totalPurchases, double net, int count, String period
});




}
/// @nodoc
class __$VoiceNoteSummaryModelCopyWithImpl<$Res>
    implements _$VoiceNoteSummaryModelCopyWith<$Res> {
  __$VoiceNoteSummaryModelCopyWithImpl(this._self, this._then);

  final _VoiceNoteSummaryModel _self;
  final $Res Function(_VoiceNoteSummaryModel) _then;

/// Create a copy of VoiceNoteSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalSales = null,Object? totalPurchases = null,Object? net = null,Object? count = null,Object? period = null,}) {
  return _then(_VoiceNoteSummaryModel(
totalSales: null == totalSales ? _self.totalSales : totalSales // ignore: cast_nullable_to_non_nullable
as double,totalPurchases: null == totalPurchases ? _self.totalPurchases : totalPurchases // ignore: cast_nullable_to_non_nullable
as double,net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as double,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
