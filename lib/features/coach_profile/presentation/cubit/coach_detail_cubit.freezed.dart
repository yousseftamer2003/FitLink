// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coach_detail_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoachDetailState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachDetailState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CoachDetailState()';
}


}

/// @nodoc
class $CoachDetailStateCopyWith<$Res>  {
$CoachDetailStateCopyWith(CoachDetailState _, $Res Function(CoachDetailState) __);
}


/// Adds pattern-matching-related methods to [CoachDetailState].
extension CoachDetailStatePatterns on CoachDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CoachDetailInitial value)?  initial,TResult Function( _CoachDetailLoading value)?  loading,TResult Function( _CoachDetailSuccess value)?  success,TResult Function( _CoachDetailFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachDetailInitial() when initial != null:
return initial(_that);case _CoachDetailLoading() when loading != null:
return loading(_that);case _CoachDetailSuccess() when success != null:
return success(_that);case _CoachDetailFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CoachDetailInitial value)  initial,required TResult Function( _CoachDetailLoading value)  loading,required TResult Function( _CoachDetailSuccess value)  success,required TResult Function( _CoachDetailFailure value)  failure,}){
final _that = this;
switch (_that) {
case _CoachDetailInitial():
return initial(_that);case _CoachDetailLoading():
return loading(_that);case _CoachDetailSuccess():
return success(_that);case _CoachDetailFailure():
return failure(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CoachDetailInitial value)?  initial,TResult? Function( _CoachDetailLoading value)?  loading,TResult? Function( _CoachDetailSuccess value)?  success,TResult? Function( _CoachDetailFailure value)?  failure,}){
final _that = this;
switch (_that) {
case _CoachDetailInitial() when initial != null:
return initial(_that);case _CoachDetailLoading() when loading != null:
return loading(_that);case _CoachDetailSuccess() when success != null:
return success(_that);case _CoachDetailFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( CoachProfileModel profile,  PublicCoachModel raw,  List<TrainingPlanModel> plans,  bool isSubmitting,  String? actionMessage,  AppMessage? actionCode)?  success,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachDetailInitial() when initial != null:
return initial();case _CoachDetailLoading() when loading != null:
return loading();case _CoachDetailSuccess() when success != null:
return success(_that.profile,_that.raw,_that.plans,_that.isSubmitting,_that.actionMessage,_that.actionCode);case _CoachDetailFailure() when failure != null:
return failure(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( CoachProfileModel profile,  PublicCoachModel raw,  List<TrainingPlanModel> plans,  bool isSubmitting,  String? actionMessage,  AppMessage? actionCode)  success,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case _CoachDetailInitial():
return initial();case _CoachDetailLoading():
return loading();case _CoachDetailSuccess():
return success(_that.profile,_that.raw,_that.plans,_that.isSubmitting,_that.actionMessage,_that.actionCode);case _CoachDetailFailure():
return failure(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( CoachProfileModel profile,  PublicCoachModel raw,  List<TrainingPlanModel> plans,  bool isSubmitting,  String? actionMessage,  AppMessage? actionCode)?  success,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case _CoachDetailInitial() when initial != null:
return initial();case _CoachDetailLoading() when loading != null:
return loading();case _CoachDetailSuccess() when success != null:
return success(_that.profile,_that.raw,_that.plans,_that.isSubmitting,_that.actionMessage,_that.actionCode);case _CoachDetailFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _CoachDetailInitial implements CoachDetailState {
  const _CoachDetailInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachDetailInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CoachDetailState.initial()';
}


}




/// @nodoc


class _CoachDetailLoading implements CoachDetailState {
  const _CoachDetailLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachDetailLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CoachDetailState.loading()';
}


}




/// @nodoc


class _CoachDetailSuccess implements CoachDetailState {
  const _CoachDetailSuccess({required this.profile, required this.raw, required final  List<TrainingPlanModel> plans, this.isSubmitting = false, this.actionMessage, this.actionCode}): _plans = plans;
  

 final  CoachProfileModel profile;
 final  PublicCoachModel raw;
 final  List<TrainingPlanModel> _plans;
 List<TrainingPlanModel> get plans {
  if (_plans is EqualUnmodifiableListView) return _plans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_plans);
}

@JsonKey() final  bool isSubmitting;
 final  String? actionMessage;
 final  AppMessage? actionCode;

/// Create a copy of CoachDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachDetailSuccessCopyWith<_CoachDetailSuccess> get copyWith => __$CoachDetailSuccessCopyWithImpl<_CoachDetailSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachDetailSuccess&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.raw, raw) || other.raw == raw)&&const DeepCollectionEquality().equals(other._plans, _plans)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.actionMessage, actionMessage) || other.actionMessage == actionMessage)&&(identical(other.actionCode, actionCode) || other.actionCode == actionCode));
}


@override
int get hashCode => Object.hash(runtimeType,profile,raw,const DeepCollectionEquality().hash(_plans),isSubmitting,actionMessage,actionCode);

@override
String toString() {
  return 'CoachDetailState.success(profile: $profile, raw: $raw, plans: $plans, isSubmitting: $isSubmitting, actionMessage: $actionMessage, actionCode: $actionCode)';
}


}

/// @nodoc
abstract mixin class _$CoachDetailSuccessCopyWith<$Res> implements $CoachDetailStateCopyWith<$Res> {
  factory _$CoachDetailSuccessCopyWith(_CoachDetailSuccess value, $Res Function(_CoachDetailSuccess) _then) = __$CoachDetailSuccessCopyWithImpl;
@useResult
$Res call({
 CoachProfileModel profile, PublicCoachModel raw, List<TrainingPlanModel> plans, bool isSubmitting, String? actionMessage, AppMessage? actionCode
});




}
/// @nodoc
class __$CoachDetailSuccessCopyWithImpl<$Res>
    implements _$CoachDetailSuccessCopyWith<$Res> {
  __$CoachDetailSuccessCopyWithImpl(this._self, this._then);

  final _CoachDetailSuccess _self;
  final $Res Function(_CoachDetailSuccess) _then;

/// Create a copy of CoachDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? profile = null,Object? raw = null,Object? plans = null,Object? isSubmitting = null,Object? actionMessage = freezed,Object? actionCode = freezed,}) {
  return _then(_CoachDetailSuccess(
profile: null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as CoachProfileModel,raw: null == raw ? _self.raw : raw // ignore: cast_nullable_to_non_nullable
as PublicCoachModel,plans: null == plans ? _self._plans : plans // ignore: cast_nullable_to_non_nullable
as List<TrainingPlanModel>,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,actionMessage: freezed == actionMessage ? _self.actionMessage : actionMessage // ignore: cast_nullable_to_non_nullable
as String?,actionCode: freezed == actionCode ? _self.actionCode : actionCode // ignore: cast_nullable_to_non_nullable
as AppMessage?,
  ));
}


}

/// @nodoc


class _CoachDetailFailure implements CoachDetailState {
  const _CoachDetailFailure(this.message);
  

 final  String message;

/// Create a copy of CoachDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachDetailFailureCopyWith<_CoachDetailFailure> get copyWith => __$CoachDetailFailureCopyWithImpl<_CoachDetailFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachDetailFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CoachDetailState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$CoachDetailFailureCopyWith<$Res> implements $CoachDetailStateCopyWith<$Res> {
  factory _$CoachDetailFailureCopyWith(_CoachDetailFailure value, $Res Function(_CoachDetailFailure) _then) = __$CoachDetailFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$CoachDetailFailureCopyWithImpl<$Res>
    implements _$CoachDetailFailureCopyWith<$Res> {
  __$CoachDetailFailureCopyWithImpl(this._self, this._then);

  final _CoachDetailFailure _self;
  final $Res Function(_CoachDetailFailure) _then;

/// Create a copy of CoachDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_CoachDetailFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
