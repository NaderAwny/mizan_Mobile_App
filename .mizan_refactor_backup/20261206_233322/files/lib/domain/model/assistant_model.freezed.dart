// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assistant_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AssistantSession {

 String get sessionId; DateTime? get expiresAt;
/// Create a copy of AssistantSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssistantSessionCopyWith<AssistantSession> get copyWith => _$AssistantSessionCopyWithImpl<AssistantSession>(this as AssistantSession, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssistantSession&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}


@override
int get hashCode => Object.hash(runtimeType,sessionId,expiresAt);

@override
String toString() {
  return 'AssistantSession(sessionId: $sessionId, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class $AssistantSessionCopyWith<$Res>  {
  factory $AssistantSessionCopyWith(AssistantSession value, $Res Function(AssistantSession) _then) = _$AssistantSessionCopyWithImpl;
@useResult
$Res call({
 String sessionId, DateTime? expiresAt
});




}
/// @nodoc
class _$AssistantSessionCopyWithImpl<$Res>
    implements $AssistantSessionCopyWith<$Res> {
  _$AssistantSessionCopyWithImpl(this._self, this._then);

  final AssistantSession _self;
  final $Res Function(AssistantSession) _then;

/// Create a copy of AssistantSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? expiresAt = freezed,}) {
  return _then(_self.copyWith(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [AssistantSession].
extension AssistantSessionPatterns on AssistantSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssistantSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssistantSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssistantSession value)  $default,){
final _that = this;
switch (_that) {
case _AssistantSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssistantSession value)?  $default,){
final _that = this;
switch (_that) {
case _AssistantSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  DateTime? expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssistantSession() when $default != null:
return $default(_that.sessionId,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  DateTime? expiresAt)  $default,) {final _that = this;
switch (_that) {
case _AssistantSession():
return $default(_that.sessionId,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  DateTime? expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _AssistantSession() when $default != null:
return $default(_that.sessionId,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc


class _AssistantSession implements AssistantSession {
  const _AssistantSession({this.sessionId = '', this.expiresAt});
  

@override@JsonKey() final  String sessionId;
@override final  DateTime? expiresAt;

/// Create a copy of AssistantSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssistantSessionCopyWith<_AssistantSession> get copyWith => __$AssistantSessionCopyWithImpl<_AssistantSession>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssistantSession&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}


@override
int get hashCode => Object.hash(runtimeType,sessionId,expiresAt);

@override
String toString() {
  return 'AssistantSession(sessionId: $sessionId, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$AssistantSessionCopyWith<$Res> implements $AssistantSessionCopyWith<$Res> {
  factory _$AssistantSessionCopyWith(_AssistantSession value, $Res Function(_AssistantSession) _then) = __$AssistantSessionCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, DateTime? expiresAt
});




}
/// @nodoc
class __$AssistantSessionCopyWithImpl<$Res>
    implements _$AssistantSessionCopyWith<$Res> {
  __$AssistantSessionCopyWithImpl(this._self, this._then);

  final _AssistantSession _self;
  final $Res Function(_AssistantSession) _then;

/// Create a copy of AssistantSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? expiresAt = freezed,}) {
  return _then(_AssistantSession(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$AssistantPendingAction {

 String get actionId; String get intent; String get summary; DateTime? get expiresAt;
/// Create a copy of AssistantPendingAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssistantPendingActionCopyWith<AssistantPendingAction> get copyWith => _$AssistantPendingActionCopyWithImpl<AssistantPendingAction>(this as AssistantPendingAction, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssistantPendingAction&&(identical(other.actionId, actionId) || other.actionId == actionId)&&(identical(other.intent, intent) || other.intent == intent)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}


@override
int get hashCode => Object.hash(runtimeType,actionId,intent,summary,expiresAt);

@override
String toString() {
  return 'AssistantPendingAction(actionId: $actionId, intent: $intent, summary: $summary, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class $AssistantPendingActionCopyWith<$Res>  {
  factory $AssistantPendingActionCopyWith(AssistantPendingAction value, $Res Function(AssistantPendingAction) _then) = _$AssistantPendingActionCopyWithImpl;
@useResult
$Res call({
 String actionId, String intent, String summary, DateTime? expiresAt
});




}
/// @nodoc
class _$AssistantPendingActionCopyWithImpl<$Res>
    implements $AssistantPendingActionCopyWith<$Res> {
  _$AssistantPendingActionCopyWithImpl(this._self, this._then);

  final AssistantPendingAction _self;
  final $Res Function(AssistantPendingAction) _then;

/// Create a copy of AssistantPendingAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? actionId = null,Object? intent = null,Object? summary = null,Object? expiresAt = freezed,}) {
  return _then(_self.copyWith(
actionId: null == actionId ? _self.actionId : actionId // ignore: cast_nullable_to_non_nullable
as String,intent: null == intent ? _self.intent : intent // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [AssistantPendingAction].
extension AssistantPendingActionPatterns on AssistantPendingAction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssistantPendingAction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssistantPendingAction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssistantPendingAction value)  $default,){
final _that = this;
switch (_that) {
case _AssistantPendingAction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssistantPendingAction value)?  $default,){
final _that = this;
switch (_that) {
case _AssistantPendingAction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String actionId,  String intent,  String summary,  DateTime? expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssistantPendingAction() when $default != null:
return $default(_that.actionId,_that.intent,_that.summary,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String actionId,  String intent,  String summary,  DateTime? expiresAt)  $default,) {final _that = this;
switch (_that) {
case _AssistantPendingAction():
return $default(_that.actionId,_that.intent,_that.summary,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String actionId,  String intent,  String summary,  DateTime? expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _AssistantPendingAction() when $default != null:
return $default(_that.actionId,_that.intent,_that.summary,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc


class _AssistantPendingAction extends AssistantPendingAction {
  const _AssistantPendingAction({this.actionId = '', this.intent = '', this.summary = '', this.expiresAt}): super._();
  

@override@JsonKey() final  String actionId;
@override@JsonKey() final  String intent;
@override@JsonKey() final  String summary;
@override final  DateTime? expiresAt;

/// Create a copy of AssistantPendingAction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssistantPendingActionCopyWith<_AssistantPendingAction> get copyWith => __$AssistantPendingActionCopyWithImpl<_AssistantPendingAction>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssistantPendingAction&&(identical(other.actionId, actionId) || other.actionId == actionId)&&(identical(other.intent, intent) || other.intent == intent)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}


@override
int get hashCode => Object.hash(runtimeType,actionId,intent,summary,expiresAt);

@override
String toString() {
  return 'AssistantPendingAction(actionId: $actionId, intent: $intent, summary: $summary, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$AssistantPendingActionCopyWith<$Res> implements $AssistantPendingActionCopyWith<$Res> {
  factory _$AssistantPendingActionCopyWith(_AssistantPendingAction value, $Res Function(_AssistantPendingAction) _then) = __$AssistantPendingActionCopyWithImpl;
@override @useResult
$Res call({
 String actionId, String intent, String summary, DateTime? expiresAt
});




}
/// @nodoc
class __$AssistantPendingActionCopyWithImpl<$Res>
    implements _$AssistantPendingActionCopyWith<$Res> {
  __$AssistantPendingActionCopyWithImpl(this._self, this._then);

  final _AssistantPendingAction _self;
  final $Res Function(_AssistantPendingAction) _then;

/// Create a copy of AssistantPendingAction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? actionId = null,Object? intent = null,Object? summary = null,Object? expiresAt = freezed,}) {
  return _then(_AssistantPendingAction(
actionId: null == actionId ? _self.actionId : actionId // ignore: cast_nullable_to_non_nullable
as String,intent: null == intent ? _self.intent : intent // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$AssistantReply {

 String get sessionId; bool get sessionReset; AssistantReplyType get type; String get message; Object? get payload; List<String> get options; AssistantPendingAction? get pendingAction;
/// Create a copy of AssistantReply
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssistantReplyCopyWith<AssistantReply> get copyWith => _$AssistantReplyCopyWithImpl<AssistantReply>(this as AssistantReply, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssistantReply&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.sessionReset, sessionReset) || other.sessionReset == sessionReset)&&(identical(other.type, type) || other.type == type)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.payload, payload)&&const DeepCollectionEquality().equals(other.options, options)&&(identical(other.pendingAction, pendingAction) || other.pendingAction == pendingAction));
}


@override
int get hashCode => Object.hash(runtimeType,sessionId,sessionReset,type,message,const DeepCollectionEquality().hash(payload),const DeepCollectionEquality().hash(options),pendingAction);

@override
String toString() {
  return 'AssistantReply(sessionId: $sessionId, sessionReset: $sessionReset, type: $type, message: $message, payload: $payload, options: $options, pendingAction: $pendingAction)';
}


}

/// @nodoc
abstract mixin class $AssistantReplyCopyWith<$Res>  {
  factory $AssistantReplyCopyWith(AssistantReply value, $Res Function(AssistantReply) _then) = _$AssistantReplyCopyWithImpl;
@useResult
$Res call({
 String sessionId, bool sessionReset, AssistantReplyType type, String message, Object? payload, List<String> options, AssistantPendingAction? pendingAction
});


$AssistantPendingActionCopyWith<$Res>? get pendingAction;

}
/// @nodoc
class _$AssistantReplyCopyWithImpl<$Res>
    implements $AssistantReplyCopyWith<$Res> {
  _$AssistantReplyCopyWithImpl(this._self, this._then);

  final AssistantReply _self;
  final $Res Function(AssistantReply) _then;

/// Create a copy of AssistantReply
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? sessionReset = null,Object? type = null,Object? message = null,Object? payload = freezed,Object? options = null,Object? pendingAction = freezed,}) {
  return _then(_self.copyWith(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,sessionReset: null == sessionReset ? _self.sessionReset : sessionReset // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AssistantReplyType,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,payload: freezed == payload ? _self.payload : payload ,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<String>,pendingAction: freezed == pendingAction ? _self.pendingAction : pendingAction // ignore: cast_nullable_to_non_nullable
as AssistantPendingAction?,
  ));
}
/// Create a copy of AssistantReply
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AssistantPendingActionCopyWith<$Res>? get pendingAction {
    if (_self.pendingAction == null) {
    return null;
  }

  return $AssistantPendingActionCopyWith<$Res>(_self.pendingAction!, (value) {
    return _then(_self.copyWith(pendingAction: value));
  });
}
}


/// Adds pattern-matching-related methods to [AssistantReply].
extension AssistantReplyPatterns on AssistantReply {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssistantReply value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssistantReply() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssistantReply value)  $default,){
final _that = this;
switch (_that) {
case _AssistantReply():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssistantReply value)?  $default,){
final _that = this;
switch (_that) {
case _AssistantReply() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  bool sessionReset,  AssistantReplyType type,  String message,  Object? payload,  List<String> options,  AssistantPendingAction? pendingAction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssistantReply() when $default != null:
return $default(_that.sessionId,_that.sessionReset,_that.type,_that.message,_that.payload,_that.options,_that.pendingAction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  bool sessionReset,  AssistantReplyType type,  String message,  Object? payload,  List<String> options,  AssistantPendingAction? pendingAction)  $default,) {final _that = this;
switch (_that) {
case _AssistantReply():
return $default(_that.sessionId,_that.sessionReset,_that.type,_that.message,_that.payload,_that.options,_that.pendingAction);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  bool sessionReset,  AssistantReplyType type,  String message,  Object? payload,  List<String> options,  AssistantPendingAction? pendingAction)?  $default,) {final _that = this;
switch (_that) {
case _AssistantReply() when $default != null:
return $default(_that.sessionId,_that.sessionReset,_that.type,_that.message,_that.payload,_that.options,_that.pendingAction);case _:
  return null;

}
}

}

/// @nodoc


class _AssistantReply implements AssistantReply {
  const _AssistantReply({this.sessionId = '', this.sessionReset = false, this.type = AssistantReplyType.answer, this.message = '', this.payload, final  List<String> options = const <String>[], this.pendingAction}): _options = options;
  

@override@JsonKey() final  String sessionId;
@override@JsonKey() final  bool sessionReset;
@override@JsonKey() final  AssistantReplyType type;
@override@JsonKey() final  String message;
@override final  Object? payload;
 final  List<String> _options;
@override@JsonKey() List<String> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

@override final  AssistantPendingAction? pendingAction;

/// Create a copy of AssistantReply
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssistantReplyCopyWith<_AssistantReply> get copyWith => __$AssistantReplyCopyWithImpl<_AssistantReply>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssistantReply&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.sessionReset, sessionReset) || other.sessionReset == sessionReset)&&(identical(other.type, type) || other.type == type)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.payload, payload)&&const DeepCollectionEquality().equals(other._options, _options)&&(identical(other.pendingAction, pendingAction) || other.pendingAction == pendingAction));
}


@override
int get hashCode => Object.hash(runtimeType,sessionId,sessionReset,type,message,const DeepCollectionEquality().hash(payload),const DeepCollectionEquality().hash(_options),pendingAction);

@override
String toString() {
  return 'AssistantReply(sessionId: $sessionId, sessionReset: $sessionReset, type: $type, message: $message, payload: $payload, options: $options, pendingAction: $pendingAction)';
}


}

/// @nodoc
abstract mixin class _$AssistantReplyCopyWith<$Res> implements $AssistantReplyCopyWith<$Res> {
  factory _$AssistantReplyCopyWith(_AssistantReply value, $Res Function(_AssistantReply) _then) = __$AssistantReplyCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, bool sessionReset, AssistantReplyType type, String message, Object? payload, List<String> options, AssistantPendingAction? pendingAction
});


@override $AssistantPendingActionCopyWith<$Res>? get pendingAction;

}
/// @nodoc
class __$AssistantReplyCopyWithImpl<$Res>
    implements _$AssistantReplyCopyWith<$Res> {
  __$AssistantReplyCopyWithImpl(this._self, this._then);

  final _AssistantReply _self;
  final $Res Function(_AssistantReply) _then;

/// Create a copy of AssistantReply
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? sessionReset = null,Object? type = null,Object? message = null,Object? payload = freezed,Object? options = null,Object? pendingAction = freezed,}) {
  return _then(_AssistantReply(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,sessionReset: null == sessionReset ? _self.sessionReset : sessionReset // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AssistantReplyType,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,payload: freezed == payload ? _self.payload : payload ,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>,pendingAction: freezed == pendingAction ? _self.pendingAction : pendingAction // ignore: cast_nullable_to_non_nullable
as AssistantPendingAction?,
  ));
}

/// Create a copy of AssistantReply
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AssistantPendingActionCopyWith<$Res>? get pendingAction {
    if (_self.pendingAction == null) {
    return null;
  }

  return $AssistantPendingActionCopyWith<$Res>(_self.pendingAction!, (value) {
    return _then(_self.copyWith(pendingAction: value));
  });
}
}

/// @nodoc
mixin _$ChatMessage {

 String get id; ChatSender get sender; String get text; AssistantReplyType get type; Object? get payload; List<String> get options; AssistantPendingAction? get pendingAction; DateTime get timestamp; bool get isFailed;
/// Create a copy of ChatMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatMessageCopyWith<ChatMessage> get copyWith => _$ChatMessageCopyWithImpl<ChatMessage>(this as ChatMessage, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.text, text) || other.text == text)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.payload, payload)&&const DeepCollectionEquality().equals(other.options, options)&&(identical(other.pendingAction, pendingAction) || other.pendingAction == pendingAction)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.isFailed, isFailed) || other.isFailed == isFailed));
}


@override
int get hashCode => Object.hash(runtimeType,id,sender,text,type,const DeepCollectionEquality().hash(payload),const DeepCollectionEquality().hash(options),pendingAction,timestamp,isFailed);

@override
String toString() {
  return 'ChatMessage(id: $id, sender: $sender, text: $text, type: $type, payload: $payload, options: $options, pendingAction: $pendingAction, timestamp: $timestamp, isFailed: $isFailed)';
}


}

/// @nodoc
abstract mixin class $ChatMessageCopyWith<$Res>  {
  factory $ChatMessageCopyWith(ChatMessage value, $Res Function(ChatMessage) _then) = _$ChatMessageCopyWithImpl;
@useResult
$Res call({
 String id, ChatSender sender, String text, AssistantReplyType type, Object? payload, List<String> options, AssistantPendingAction? pendingAction, DateTime timestamp, bool isFailed
});


$AssistantPendingActionCopyWith<$Res>? get pendingAction;

}
/// @nodoc
class _$ChatMessageCopyWithImpl<$Res>
    implements $ChatMessageCopyWith<$Res> {
  _$ChatMessageCopyWithImpl(this._self, this._then);

  final ChatMessage _self;
  final $Res Function(ChatMessage) _then;

/// Create a copy of ChatMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sender = null,Object? text = null,Object? type = null,Object? payload = freezed,Object? options = null,Object? pendingAction = freezed,Object? timestamp = null,Object? isFailed = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sender: null == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as ChatSender,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AssistantReplyType,payload: freezed == payload ? _self.payload : payload ,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<String>,pendingAction: freezed == pendingAction ? _self.pendingAction : pendingAction // ignore: cast_nullable_to_non_nullable
as AssistantPendingAction?,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,isFailed: null == isFailed ? _self.isFailed : isFailed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ChatMessage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AssistantPendingActionCopyWith<$Res>? get pendingAction {
    if (_self.pendingAction == null) {
    return null;
  }

  return $AssistantPendingActionCopyWith<$Res>(_self.pendingAction!, (value) {
    return _then(_self.copyWith(pendingAction: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChatMessage].
extension ChatMessagePatterns on ChatMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatMessage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatMessage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatMessage value)  $default,){
final _that = this;
switch (_that) {
case _ChatMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatMessage value)?  $default,){
final _that = this;
switch (_that) {
case _ChatMessage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  ChatSender sender,  String text,  AssistantReplyType type,  Object? payload,  List<String> options,  AssistantPendingAction? pendingAction,  DateTime timestamp,  bool isFailed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatMessage() when $default != null:
return $default(_that.id,_that.sender,_that.text,_that.type,_that.payload,_that.options,_that.pendingAction,_that.timestamp,_that.isFailed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  ChatSender sender,  String text,  AssistantReplyType type,  Object? payload,  List<String> options,  AssistantPendingAction? pendingAction,  DateTime timestamp,  bool isFailed)  $default,) {final _that = this;
switch (_that) {
case _ChatMessage():
return $default(_that.id,_that.sender,_that.text,_that.type,_that.payload,_that.options,_that.pendingAction,_that.timestamp,_that.isFailed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  ChatSender sender,  String text,  AssistantReplyType type,  Object? payload,  List<String> options,  AssistantPendingAction? pendingAction,  DateTime timestamp,  bool isFailed)?  $default,) {final _that = this;
switch (_that) {
case _ChatMessage() when $default != null:
return $default(_that.id,_that.sender,_that.text,_that.type,_that.payload,_that.options,_that.pendingAction,_that.timestamp,_that.isFailed);case _:
  return null;

}
}

}

/// @nodoc


class _ChatMessage implements ChatMessage {
  const _ChatMessage({required this.id, required this.sender, required this.text, this.type = AssistantReplyType.answer, this.payload, final  List<String> options = const <String>[], this.pendingAction, required this.timestamp, this.isFailed = false}): _options = options;
  

@override final  String id;
@override final  ChatSender sender;
@override final  String text;
@override@JsonKey() final  AssistantReplyType type;
@override final  Object? payload;
 final  List<String> _options;
@override@JsonKey() List<String> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

@override final  AssistantPendingAction? pendingAction;
@override final  DateTime timestamp;
@override@JsonKey() final  bool isFailed;

/// Create a copy of ChatMessage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatMessageCopyWith<_ChatMessage> get copyWith => __$ChatMessageCopyWithImpl<_ChatMessage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.text, text) || other.text == text)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.payload, payload)&&const DeepCollectionEquality().equals(other._options, _options)&&(identical(other.pendingAction, pendingAction) || other.pendingAction == pendingAction)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.isFailed, isFailed) || other.isFailed == isFailed));
}


@override
int get hashCode => Object.hash(runtimeType,id,sender,text,type,const DeepCollectionEquality().hash(payload),const DeepCollectionEquality().hash(_options),pendingAction,timestamp,isFailed);

@override
String toString() {
  return 'ChatMessage(id: $id, sender: $sender, text: $text, type: $type, payload: $payload, options: $options, pendingAction: $pendingAction, timestamp: $timestamp, isFailed: $isFailed)';
}


}

/// @nodoc
abstract mixin class _$ChatMessageCopyWith<$Res> implements $ChatMessageCopyWith<$Res> {
  factory _$ChatMessageCopyWith(_ChatMessage value, $Res Function(_ChatMessage) _then) = __$ChatMessageCopyWithImpl;
@override @useResult
$Res call({
 String id, ChatSender sender, String text, AssistantReplyType type, Object? payload, List<String> options, AssistantPendingAction? pendingAction, DateTime timestamp, bool isFailed
});


@override $AssistantPendingActionCopyWith<$Res>? get pendingAction;

}
/// @nodoc
class __$ChatMessageCopyWithImpl<$Res>
    implements _$ChatMessageCopyWith<$Res> {
  __$ChatMessageCopyWithImpl(this._self, this._then);

  final _ChatMessage _self;
  final $Res Function(_ChatMessage) _then;

/// Create a copy of ChatMessage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sender = null,Object? text = null,Object? type = null,Object? payload = freezed,Object? options = null,Object? pendingAction = freezed,Object? timestamp = null,Object? isFailed = null,}) {
  return _then(_ChatMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sender: null == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as ChatSender,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AssistantReplyType,payload: freezed == payload ? _self.payload : payload ,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>,pendingAction: freezed == pendingAction ? _self.pendingAction : pendingAction // ignore: cast_nullable_to_non_nullable
as AssistantPendingAction?,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,isFailed: null == isFailed ? _self.isFailed : isFailed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ChatMessage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AssistantPendingActionCopyWith<$Res>? get pendingAction {
    if (_self.pendingAction == null) {
    return null;
  }

  return $AssistantPendingActionCopyWith<$Res>(_self.pendingAction!, (value) {
    return _then(_self.copyWith(pendingAction: value));
  });
}
}

// dart format on
