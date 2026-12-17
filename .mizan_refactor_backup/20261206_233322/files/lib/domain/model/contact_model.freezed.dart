// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Contact {

 String get id; String get name; String get phoneNumber; String get notes; bool get isVip; String get contactEmail; String get createdAt; String get updatedAt;
/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactCopyWith<Contact> get copyWith => _$ContactCopyWithImpl<Contact>(this as Contact, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Contact&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.isVip, isVip) || other.isVip == isVip)&&(identical(other.contactEmail, contactEmail) || other.contactEmail == contactEmail)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,phoneNumber,notes,isVip,contactEmail,createdAt,updatedAt);

@override
String toString() {
  return 'Contact(id: $id, name: $name, phoneNumber: $phoneNumber, notes: $notes, isVip: $isVip, contactEmail: $contactEmail, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $ContactCopyWith<$Res>  {
  factory $ContactCopyWith(Contact value, $Res Function(Contact) _then) = _$ContactCopyWithImpl;
@useResult
$Res call({
 String id, String name, String phoneNumber, String notes, bool isVip, String contactEmail, String createdAt, String updatedAt
});




}
/// @nodoc
class _$ContactCopyWithImpl<$Res>
    implements $ContactCopyWith<$Res> {
  _$ContactCopyWithImpl(this._self, this._then);

  final Contact _self;
  final $Res Function(Contact) _then;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? phoneNumber = null,Object? notes = null,Object? isVip = null,Object? contactEmail = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,isVip: null == isVip ? _self.isVip : isVip // ignore: cast_nullable_to_non_nullable
as bool,contactEmail: null == contactEmail ? _self.contactEmail : contactEmail // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Contact].
extension ContactPatterns on Contact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Contact value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Contact() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Contact value)  $default,){
final _that = this;
switch (_that) {
case _Contact():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Contact value)?  $default,){
final _that = this;
switch (_that) {
case _Contact() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String phoneNumber,  String notes,  bool isVip,  String contactEmail,  String createdAt,  String updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Contact() when $default != null:
return $default(_that.id,_that.name,_that.phoneNumber,_that.notes,_that.isVip,_that.contactEmail,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String phoneNumber,  String notes,  bool isVip,  String contactEmail,  String createdAt,  String updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Contact():
return $default(_that.id,_that.name,_that.phoneNumber,_that.notes,_that.isVip,_that.contactEmail,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String phoneNumber,  String notes,  bool isVip,  String contactEmail,  String createdAt,  String updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Contact() when $default != null:
return $default(_that.id,_that.name,_that.phoneNumber,_that.notes,_that.isVip,_that.contactEmail,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _Contact implements Contact {
  const _Contact({this.id = '', this.name = '', this.phoneNumber = '', this.notes = '', this.isVip = false, this.contactEmail = '', this.createdAt = '', this.updatedAt = ''});
  

@override@JsonKey() final  String id;
@override@JsonKey() final  String name;
@override@JsonKey() final  String phoneNumber;
@override@JsonKey() final  String notes;
@override@JsonKey() final  bool isVip;
@override@JsonKey() final  String contactEmail;
@override@JsonKey() final  String createdAt;
@override@JsonKey() final  String updatedAt;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactCopyWith<_Contact> get copyWith => __$ContactCopyWithImpl<_Contact>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Contact&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.isVip, isVip) || other.isVip == isVip)&&(identical(other.contactEmail, contactEmail) || other.contactEmail == contactEmail)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,phoneNumber,notes,isVip,contactEmail,createdAt,updatedAt);

@override
String toString() {
  return 'Contact(id: $id, name: $name, phoneNumber: $phoneNumber, notes: $notes, isVip: $isVip, contactEmail: $contactEmail, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ContactCopyWith<$Res> implements $ContactCopyWith<$Res> {
  factory _$ContactCopyWith(_Contact value, $Res Function(_Contact) _then) = __$ContactCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String phoneNumber, String notes, bool isVip, String contactEmail, String createdAt, String updatedAt
});




}
/// @nodoc
class __$ContactCopyWithImpl<$Res>
    implements _$ContactCopyWith<$Res> {
  __$ContactCopyWithImpl(this._self, this._then);

  final _Contact _self;
  final $Res Function(_Contact) _then;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? phoneNumber = null,Object? notes = null,Object? isVip = null,Object? contactEmail = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_Contact(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,isVip: null == isVip ? _self.isVip : isVip // ignore: cast_nullable_to_non_nullable
as bool,contactEmail: null == contactEmail ? _self.contactEmail : contactEmail // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ContactsPage {

 List<Contact> get items; int get totalCount; int get page; int get pageSize; int get totalPages;
/// Create a copy of ContactsPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactsPageCopyWith<ContactsPage> get copyWith => _$ContactsPageCopyWithImpl<ContactsPage>(this as ContactsPage, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactsPage&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),totalCount,page,pageSize,totalPages);

@override
String toString() {
  return 'ContactsPage(items: $items, totalCount: $totalCount, page: $page, pageSize: $pageSize, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class $ContactsPageCopyWith<$Res>  {
  factory $ContactsPageCopyWith(ContactsPage value, $Res Function(ContactsPage) _then) = _$ContactsPageCopyWithImpl;
@useResult
$Res call({
 List<Contact> items, int totalCount, int page, int pageSize, int totalPages
});




}
/// @nodoc
class _$ContactsPageCopyWithImpl<$Res>
    implements $ContactsPageCopyWith<$Res> {
  _$ContactsPageCopyWithImpl(this._self, this._then);

  final ContactsPage _self;
  final $Res Function(ContactsPage) _then;

/// Create a copy of ContactsPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? totalCount = null,Object? page = null,Object? pageSize = null,Object? totalPages = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Contact>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactsPage].
extension ContactsPagePatterns on ContactsPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactsPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactsPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactsPage value)  $default,){
final _that = this;
switch (_that) {
case _ContactsPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactsPage value)?  $default,){
final _that = this;
switch (_that) {
case _ContactsPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Contact> items,  int totalCount,  int page,  int pageSize,  int totalPages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactsPage() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Contact> items,  int totalCount,  int page,  int pageSize,  int totalPages)  $default,) {final _that = this;
switch (_that) {
case _ContactsPage():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Contact> items,  int totalCount,  int page,  int pageSize,  int totalPages)?  $default,) {final _that = this;
switch (_that) {
case _ContactsPage() when $default != null:
return $default(_that.items,_that.totalCount,_that.page,_that.pageSize,_that.totalPages);case _:
  return null;

}
}

}

/// @nodoc


class _ContactsPage implements ContactsPage {
  const _ContactsPage({final  List<Contact> items = const <Contact>[], this.totalCount = 0, this.page = 1, this.pageSize = 20, this.totalPages = 1}): _items = items;
  

 final  List<Contact> _items;
@override@JsonKey() List<Contact> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int totalCount;
@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int totalPages;

/// Create a copy of ContactsPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactsPageCopyWith<_ContactsPage> get copyWith => __$ContactsPageCopyWithImpl<_ContactsPage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactsPage&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),totalCount,page,pageSize,totalPages);

@override
String toString() {
  return 'ContactsPage(items: $items, totalCount: $totalCount, page: $page, pageSize: $pageSize, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class _$ContactsPageCopyWith<$Res> implements $ContactsPageCopyWith<$Res> {
  factory _$ContactsPageCopyWith(_ContactsPage value, $Res Function(_ContactsPage) _then) = __$ContactsPageCopyWithImpl;
@override @useResult
$Res call({
 List<Contact> items, int totalCount, int page, int pageSize, int totalPages
});




}
/// @nodoc
class __$ContactsPageCopyWithImpl<$Res>
    implements _$ContactsPageCopyWith<$Res> {
  __$ContactsPageCopyWithImpl(this._self, this._then);

  final _ContactsPage _self;
  final $Res Function(_ContactsPage) _then;

/// Create a copy of ContactsPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? totalCount = null,Object? page = null,Object? pageSize = null,Object? totalPages = null,}) {
  return _then(_ContactsPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Contact>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ContactProfile {

 String get contactId; String get contactName; String get phoneNumber; String get notes; String get contactEmail; bool get isVip; int get totalTransactions; num get totalAmount; List<ContactTransaction> get transactions;
/// Create a copy of ContactProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactProfileCopyWith<ContactProfile> get copyWith => _$ContactProfileCopyWithImpl<ContactProfile>(this as ContactProfile, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactProfile&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.contactEmail, contactEmail) || other.contactEmail == contactEmail)&&(identical(other.isVip, isVip) || other.isVip == isVip)&&(identical(other.totalTransactions, totalTransactions) || other.totalTransactions == totalTransactions)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&const DeepCollectionEquality().equals(other.transactions, transactions));
}


@override
int get hashCode => Object.hash(runtimeType,contactId,contactName,phoneNumber,notes,contactEmail,isVip,totalTransactions,totalAmount,const DeepCollectionEquality().hash(transactions));

@override
String toString() {
  return 'ContactProfile(contactId: $contactId, contactName: $contactName, phoneNumber: $phoneNumber, notes: $notes, contactEmail: $contactEmail, isVip: $isVip, totalTransactions: $totalTransactions, totalAmount: $totalAmount, transactions: $transactions)';
}


}

/// @nodoc
abstract mixin class $ContactProfileCopyWith<$Res>  {
  factory $ContactProfileCopyWith(ContactProfile value, $Res Function(ContactProfile) _then) = _$ContactProfileCopyWithImpl;
@useResult
$Res call({
 String contactId, String contactName, String phoneNumber, String notes, String contactEmail, bool isVip, int totalTransactions, num totalAmount, List<ContactTransaction> transactions
});




}
/// @nodoc
class _$ContactProfileCopyWithImpl<$Res>
    implements $ContactProfileCopyWith<$Res> {
  _$ContactProfileCopyWithImpl(this._self, this._then);

  final ContactProfile _self;
  final $Res Function(ContactProfile) _then;

/// Create a copy of ContactProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contactId = null,Object? contactName = null,Object? phoneNumber = null,Object? notes = null,Object? contactEmail = null,Object? isVip = null,Object? totalTransactions = null,Object? totalAmount = null,Object? transactions = null,}) {
  return _then(_self.copyWith(
contactId: null == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String,contactName: null == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,contactEmail: null == contactEmail ? _self.contactEmail : contactEmail // ignore: cast_nullable_to_non_nullable
as String,isVip: null == isVip ? _self.isVip : isVip // ignore: cast_nullable_to_non_nullable
as bool,totalTransactions: null == totalTransactions ? _self.totalTransactions : totalTransactions // ignore: cast_nullable_to_non_nullable
as int,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as num,transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<ContactTransaction>,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactProfile].
extension ContactProfilePatterns on ContactProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactProfile value)  $default,){
final _that = this;
switch (_that) {
case _ContactProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactProfile value)?  $default,){
final _that = this;
switch (_that) {
case _ContactProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String contactId,  String contactName,  String phoneNumber,  String notes,  String contactEmail,  bool isVip,  int totalTransactions,  num totalAmount,  List<ContactTransaction> transactions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactProfile() when $default != null:
return $default(_that.contactId,_that.contactName,_that.phoneNumber,_that.notes,_that.contactEmail,_that.isVip,_that.totalTransactions,_that.totalAmount,_that.transactions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String contactId,  String contactName,  String phoneNumber,  String notes,  String contactEmail,  bool isVip,  int totalTransactions,  num totalAmount,  List<ContactTransaction> transactions)  $default,) {final _that = this;
switch (_that) {
case _ContactProfile():
return $default(_that.contactId,_that.contactName,_that.phoneNumber,_that.notes,_that.contactEmail,_that.isVip,_that.totalTransactions,_that.totalAmount,_that.transactions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String contactId,  String contactName,  String phoneNumber,  String notes,  String contactEmail,  bool isVip,  int totalTransactions,  num totalAmount,  List<ContactTransaction> transactions)?  $default,) {final _that = this;
switch (_that) {
case _ContactProfile() when $default != null:
return $default(_that.contactId,_that.contactName,_that.phoneNumber,_that.notes,_that.contactEmail,_that.isVip,_that.totalTransactions,_that.totalAmount,_that.transactions);case _:
  return null;

}
}

}

/// @nodoc


class _ContactProfile implements ContactProfile {
  const _ContactProfile({this.contactId = '', this.contactName = '', this.phoneNumber = '', this.notes = '', this.contactEmail = '', this.isVip = false, this.totalTransactions = 0, this.totalAmount = 0, final  List<ContactTransaction> transactions = const <ContactTransaction>[]}): _transactions = transactions;
  

@override@JsonKey() final  String contactId;
@override@JsonKey() final  String contactName;
@override@JsonKey() final  String phoneNumber;
@override@JsonKey() final  String notes;
@override@JsonKey() final  String contactEmail;
@override@JsonKey() final  bool isVip;
@override@JsonKey() final  int totalTransactions;
@override@JsonKey() final  num totalAmount;
 final  List<ContactTransaction> _transactions;
@override@JsonKey() List<ContactTransaction> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transactions);
}


/// Create a copy of ContactProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactProfileCopyWith<_ContactProfile> get copyWith => __$ContactProfileCopyWithImpl<_ContactProfile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactProfile&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.contactEmail, contactEmail) || other.contactEmail == contactEmail)&&(identical(other.isVip, isVip) || other.isVip == isVip)&&(identical(other.totalTransactions, totalTransactions) || other.totalTransactions == totalTransactions)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&const DeepCollectionEquality().equals(other._transactions, _transactions));
}


@override
int get hashCode => Object.hash(runtimeType,contactId,contactName,phoneNumber,notes,contactEmail,isVip,totalTransactions,totalAmount,const DeepCollectionEquality().hash(_transactions));

@override
String toString() {
  return 'ContactProfile(contactId: $contactId, contactName: $contactName, phoneNumber: $phoneNumber, notes: $notes, contactEmail: $contactEmail, isVip: $isVip, totalTransactions: $totalTransactions, totalAmount: $totalAmount, transactions: $transactions)';
}


}

/// @nodoc
abstract mixin class _$ContactProfileCopyWith<$Res> implements $ContactProfileCopyWith<$Res> {
  factory _$ContactProfileCopyWith(_ContactProfile value, $Res Function(_ContactProfile) _then) = __$ContactProfileCopyWithImpl;
@override @useResult
$Res call({
 String contactId, String contactName, String phoneNumber, String notes, String contactEmail, bool isVip, int totalTransactions, num totalAmount, List<ContactTransaction> transactions
});




}
/// @nodoc
class __$ContactProfileCopyWithImpl<$Res>
    implements _$ContactProfileCopyWith<$Res> {
  __$ContactProfileCopyWithImpl(this._self, this._then);

  final _ContactProfile _self;
  final $Res Function(_ContactProfile) _then;

/// Create a copy of ContactProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contactId = null,Object? contactName = null,Object? phoneNumber = null,Object? notes = null,Object? contactEmail = null,Object? isVip = null,Object? totalTransactions = null,Object? totalAmount = null,Object? transactions = null,}) {
  return _then(_ContactProfile(
contactId: null == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String,contactName: null == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,contactEmail: null == contactEmail ? _self.contactEmail : contactEmail // ignore: cast_nullable_to_non_nullable
as String,isVip: null == isVip ? _self.isVip : isVip // ignore: cast_nullable_to_non_nullable
as bool,totalTransactions: null == totalTransactions ? _self.totalTransactions : totalTransactions // ignore: cast_nullable_to_non_nullable
as int,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as num,transactions: null == transactions ? _self._transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<ContactTransaction>,
  ));
}


}

/// @nodoc
mixin _$ContactTransaction {

 String get id; String get partyName; String get type; num get amount; String get paymentMethod; String get transactionDate;
/// Create a copy of ContactTransaction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactTransactionCopyWith<ContactTransaction> get copyWith => _$ContactTransactionCopyWithImpl<ContactTransaction>(this as ContactTransaction, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactTransaction&&(identical(other.id, id) || other.id == id)&&(identical(other.partyName, partyName) || other.partyName == partyName)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate));
}


@override
int get hashCode => Object.hash(runtimeType,id,partyName,type,amount,paymentMethod,transactionDate);

@override
String toString() {
  return 'ContactTransaction(id: $id, partyName: $partyName, type: $type, amount: $amount, paymentMethod: $paymentMethod, transactionDate: $transactionDate)';
}


}

/// @nodoc
abstract mixin class $ContactTransactionCopyWith<$Res>  {
  factory $ContactTransactionCopyWith(ContactTransaction value, $Res Function(ContactTransaction) _then) = _$ContactTransactionCopyWithImpl;
@useResult
$Res call({
 String id, String partyName, String type, num amount, String paymentMethod, String transactionDate
});




}
/// @nodoc
class _$ContactTransactionCopyWithImpl<$Res>
    implements $ContactTransactionCopyWith<$Res> {
  _$ContactTransactionCopyWithImpl(this._self, this._then);

  final ContactTransaction _self;
  final $Res Function(ContactTransaction) _then;

/// Create a copy of ContactTransaction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? partyName = null,Object? type = null,Object? amount = null,Object? paymentMethod = null,Object? transactionDate = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,partyName: null == partyName ? _self.partyName : partyName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactTransaction].
extension ContactTransactionPatterns on ContactTransaction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactTransaction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactTransaction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactTransaction value)  $default,){
final _that = this;
switch (_that) {
case _ContactTransaction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactTransaction value)?  $default,){
final _that = this;
switch (_that) {
case _ContactTransaction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String partyName,  String type,  num amount,  String paymentMethod,  String transactionDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactTransaction() when $default != null:
return $default(_that.id,_that.partyName,_that.type,_that.amount,_that.paymentMethod,_that.transactionDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String partyName,  String type,  num amount,  String paymentMethod,  String transactionDate)  $default,) {final _that = this;
switch (_that) {
case _ContactTransaction():
return $default(_that.id,_that.partyName,_that.type,_that.amount,_that.paymentMethod,_that.transactionDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String partyName,  String type,  num amount,  String paymentMethod,  String transactionDate)?  $default,) {final _that = this;
switch (_that) {
case _ContactTransaction() when $default != null:
return $default(_that.id,_that.partyName,_that.type,_that.amount,_that.paymentMethod,_that.transactionDate);case _:
  return null;

}
}

}

/// @nodoc


class _ContactTransaction implements ContactTransaction {
  const _ContactTransaction({this.id = '', this.partyName = '', this.type = '', this.amount = 0, this.paymentMethod = '', this.transactionDate = ''});
  

@override@JsonKey() final  String id;
@override@JsonKey() final  String partyName;
@override@JsonKey() final  String type;
@override@JsonKey() final  num amount;
@override@JsonKey() final  String paymentMethod;
@override@JsonKey() final  String transactionDate;

/// Create a copy of ContactTransaction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactTransactionCopyWith<_ContactTransaction> get copyWith => __$ContactTransactionCopyWithImpl<_ContactTransaction>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactTransaction&&(identical(other.id, id) || other.id == id)&&(identical(other.partyName, partyName) || other.partyName == partyName)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate));
}


@override
int get hashCode => Object.hash(runtimeType,id,partyName,type,amount,paymentMethod,transactionDate);

@override
String toString() {
  return 'ContactTransaction(id: $id, partyName: $partyName, type: $type, amount: $amount, paymentMethod: $paymentMethod, transactionDate: $transactionDate)';
}


}

/// @nodoc
abstract mixin class _$ContactTransactionCopyWith<$Res> implements $ContactTransactionCopyWith<$Res> {
  factory _$ContactTransactionCopyWith(_ContactTransaction value, $Res Function(_ContactTransaction) _then) = __$ContactTransactionCopyWithImpl;
@override @useResult
$Res call({
 String id, String partyName, String type, num amount, String paymentMethod, String transactionDate
});




}
/// @nodoc
class __$ContactTransactionCopyWithImpl<$Res>
    implements _$ContactTransactionCopyWith<$Res> {
  __$ContactTransactionCopyWithImpl(this._self, this._then);

  final _ContactTransaction _self;
  final $Res Function(_ContactTransaction) _then;

/// Create a copy of ContactTransaction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? partyName = null,Object? type = null,Object? amount = null,Object? paymentMethod = null,Object? transactionDate = null,}) {
  return _then(_ContactTransaction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,partyName: null == partyName ? _self.partyName : partyName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
