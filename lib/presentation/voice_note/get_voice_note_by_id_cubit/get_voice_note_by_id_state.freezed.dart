// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_voice_note_by_id_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GetVoiceNoteByIdState {

 FlowState? get flowState; VoiceNoteModel? get data; bool get isPlaying; Duration get currentPosition; Duration get totalDuration; bool get isDeleted;
/// Create a copy of GetVoiceNoteByIdState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetVoiceNoteByIdStateCopyWith<GetVoiceNoteByIdState> get copyWith => _$GetVoiceNoteByIdStateCopyWithImpl<GetVoiceNoteByIdState>(this as GetVoiceNoteByIdState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetVoiceNoteByIdState&&(identical(other.flowState, flowState) || other.flowState == flowState)&&(identical(other.data, data) || other.data == data)&&(identical(other.isPlaying, isPlaying) || other.isPlaying == isPlaying)&&(identical(other.currentPosition, currentPosition) || other.currentPosition == currentPosition)&&(identical(other.totalDuration, totalDuration) || other.totalDuration == totalDuration)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}


@override
int get hashCode => Object.hash(runtimeType,flowState,data,isPlaying,currentPosition,totalDuration,isDeleted);

@override
String toString() {
  return 'GetVoiceNoteByIdState(flowState: $flowState, data: $data, isPlaying: $isPlaying, currentPosition: $currentPosition, totalDuration: $totalDuration, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $GetVoiceNoteByIdStateCopyWith<$Res>  {
  factory $GetVoiceNoteByIdStateCopyWith(GetVoiceNoteByIdState value, $Res Function(GetVoiceNoteByIdState) _then) = _$GetVoiceNoteByIdStateCopyWithImpl;
@useResult
$Res call({
 FlowState? flowState, VoiceNoteModel? data, bool isPlaying, Duration currentPosition, Duration totalDuration, bool isDeleted
});


$VoiceNoteModelCopyWith<$Res>? get data;

}
/// @nodoc
class _$GetVoiceNoteByIdStateCopyWithImpl<$Res>
    implements $GetVoiceNoteByIdStateCopyWith<$Res> {
  _$GetVoiceNoteByIdStateCopyWithImpl(this._self, this._then);

  final GetVoiceNoteByIdState _self;
  final $Res Function(GetVoiceNoteByIdState) _then;

/// Create a copy of GetVoiceNoteByIdState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flowState = freezed,Object? data = freezed,Object? isPlaying = null,Object? currentPosition = null,Object? totalDuration = null,Object? isDeleted = null,}) {
  return _then(_self.copyWith(
flowState: freezed == flowState ? _self.flowState : flowState // ignore: cast_nullable_to_non_nullable
as FlowState?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as VoiceNoteModel?,isPlaying: null == isPlaying ? _self.isPlaying : isPlaying // ignore: cast_nullable_to_non_nullable
as bool,currentPosition: null == currentPosition ? _self.currentPosition : currentPosition // ignore: cast_nullable_to_non_nullable
as Duration,totalDuration: null == totalDuration ? _self.totalDuration : totalDuration // ignore: cast_nullable_to_non_nullable
as Duration,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of GetVoiceNoteByIdState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VoiceNoteModelCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $VoiceNoteModelCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [GetVoiceNoteByIdState].
extension GetVoiceNoteByIdStatePatterns on GetVoiceNoteByIdState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetVoiceNoteByIdState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetVoiceNoteByIdState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetVoiceNoteByIdState value)  $default,){
final _that = this;
switch (_that) {
case _GetVoiceNoteByIdState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetVoiceNoteByIdState value)?  $default,){
final _that = this;
switch (_that) {
case _GetVoiceNoteByIdState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FlowState? flowState,  VoiceNoteModel? data,  bool isPlaying,  Duration currentPosition,  Duration totalDuration,  bool isDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetVoiceNoteByIdState() when $default != null:
return $default(_that.flowState,_that.data,_that.isPlaying,_that.currentPosition,_that.totalDuration,_that.isDeleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FlowState? flowState,  VoiceNoteModel? data,  bool isPlaying,  Duration currentPosition,  Duration totalDuration,  bool isDeleted)  $default,) {final _that = this;
switch (_that) {
case _GetVoiceNoteByIdState():
return $default(_that.flowState,_that.data,_that.isPlaying,_that.currentPosition,_that.totalDuration,_that.isDeleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FlowState? flowState,  VoiceNoteModel? data,  bool isPlaying,  Duration currentPosition,  Duration totalDuration,  bool isDeleted)?  $default,) {final _that = this;
switch (_that) {
case _GetVoiceNoteByIdState() when $default != null:
return $default(_that.flowState,_that.data,_that.isPlaying,_that.currentPosition,_that.totalDuration,_that.isDeleted);case _:
  return null;

}
}

}

/// @nodoc


class _GetVoiceNoteByIdState implements GetVoiceNoteByIdState {
  const _GetVoiceNoteByIdState({this.flowState, this.data, this.isPlaying = false, this.currentPosition = Duration.zero, this.totalDuration = Duration.zero, this.isDeleted = false});
  

@override final  FlowState? flowState;
@override final  VoiceNoteModel? data;
@override@JsonKey() final  bool isPlaying;
@override@JsonKey() final  Duration currentPosition;
@override@JsonKey() final  Duration totalDuration;
@override@JsonKey() final  bool isDeleted;

/// Create a copy of GetVoiceNoteByIdState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetVoiceNoteByIdStateCopyWith<_GetVoiceNoteByIdState> get copyWith => __$GetVoiceNoteByIdStateCopyWithImpl<_GetVoiceNoteByIdState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetVoiceNoteByIdState&&(identical(other.flowState, flowState) || other.flowState == flowState)&&(identical(other.data, data) || other.data == data)&&(identical(other.isPlaying, isPlaying) || other.isPlaying == isPlaying)&&(identical(other.currentPosition, currentPosition) || other.currentPosition == currentPosition)&&(identical(other.totalDuration, totalDuration) || other.totalDuration == totalDuration)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}


@override
int get hashCode => Object.hash(runtimeType,flowState,data,isPlaying,currentPosition,totalDuration,isDeleted);

@override
String toString() {
  return 'GetVoiceNoteByIdState(flowState: $flowState, data: $data, isPlaying: $isPlaying, currentPosition: $currentPosition, totalDuration: $totalDuration, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class _$GetVoiceNoteByIdStateCopyWith<$Res> implements $GetVoiceNoteByIdStateCopyWith<$Res> {
  factory _$GetVoiceNoteByIdStateCopyWith(_GetVoiceNoteByIdState value, $Res Function(_GetVoiceNoteByIdState) _then) = __$GetVoiceNoteByIdStateCopyWithImpl;
@override @useResult
$Res call({
 FlowState? flowState, VoiceNoteModel? data, bool isPlaying, Duration currentPosition, Duration totalDuration, bool isDeleted
});


@override $VoiceNoteModelCopyWith<$Res>? get data;

}
/// @nodoc
class __$GetVoiceNoteByIdStateCopyWithImpl<$Res>
    implements _$GetVoiceNoteByIdStateCopyWith<$Res> {
  __$GetVoiceNoteByIdStateCopyWithImpl(this._self, this._then);

  final _GetVoiceNoteByIdState _self;
  final $Res Function(_GetVoiceNoteByIdState) _then;

/// Create a copy of GetVoiceNoteByIdState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flowState = freezed,Object? data = freezed,Object? isPlaying = null,Object? currentPosition = null,Object? totalDuration = null,Object? isDeleted = null,}) {
  return _then(_GetVoiceNoteByIdState(
flowState: freezed == flowState ? _self.flowState : flowState // ignore: cast_nullable_to_non_nullable
as FlowState?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as VoiceNoteModel?,isPlaying: null == isPlaying ? _self.isPlaying : isPlaying // ignore: cast_nullable_to_non_nullable
as bool,currentPosition: null == currentPosition ? _self.currentPosition : currentPosition // ignore: cast_nullable_to_non_nullable
as Duration,totalDuration: null == totalDuration ? _self.totalDuration : totalDuration // ignore: cast_nullable_to_non_nullable
as Duration,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of GetVoiceNoteByIdState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VoiceNoteModelCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $VoiceNoteModelCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
