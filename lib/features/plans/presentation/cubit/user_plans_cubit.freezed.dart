// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_plans_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserPlansState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserPlansState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserPlansState()';
}


}

/// @nodoc
class $UserPlansStateCopyWith<$Res>  {
$UserPlansStateCopyWith(UserPlansState _, $Res Function(UserPlansState) __);
}


/// Adds pattern-matching-related methods to [UserPlansState].
extension UserPlansStatePatterns on UserPlansState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _UserPlansInitial value)?  initial,TResult Function( _UserPlansLoading value)?  loading,TResult Function( _UserPlansSuccess value)?  success,TResult Function( _UserPlansDetail value)?  detail,TResult Function( _UserPlansFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserPlansInitial() when initial != null:
return initial(_that);case _UserPlansLoading() when loading != null:
return loading(_that);case _UserPlansSuccess() when success != null:
return success(_that);case _UserPlansDetail() when detail != null:
return detail(_that);case _UserPlansFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _UserPlansInitial value)  initial,required TResult Function( _UserPlansLoading value)  loading,required TResult Function( _UserPlansSuccess value)  success,required TResult Function( _UserPlansDetail value)  detail,required TResult Function( _UserPlansFailure value)  failure,}){
final _that = this;
switch (_that) {
case _UserPlansInitial():
return initial(_that);case _UserPlansLoading():
return loading(_that);case _UserPlansSuccess():
return success(_that);case _UserPlansDetail():
return detail(_that);case _UserPlansFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _UserPlansInitial value)?  initial,TResult? Function( _UserPlansLoading value)?  loading,TResult? Function( _UserPlansSuccess value)?  success,TResult? Function( _UserPlansDetail value)?  detail,TResult? Function( _UserPlansFailure value)?  failure,}){
final _that = this;
switch (_that) {
case _UserPlansInitial() when initial != null:
return initial(_that);case _UserPlansLoading() when loading != null:
return loading(_that);case _UserPlansSuccess() when success != null:
return success(_that);case _UserPlansDetail() when detail != null:
return detail(_that);case _UserPlansFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<PlanAssignmentModel> assigned,  List<PlanAssignmentModel> requests,  List<SubscriptionEntity> subscriptions)?  success,TResult Function( PlanAssignmentModel plan)?  detail,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserPlansInitial() when initial != null:
return initial();case _UserPlansLoading() when loading != null:
return loading();case _UserPlansSuccess() when success != null:
return success(_that.assigned,_that.requests,_that.subscriptions);case _UserPlansDetail() when detail != null:
return detail(_that.plan);case _UserPlansFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<PlanAssignmentModel> assigned,  List<PlanAssignmentModel> requests,  List<SubscriptionEntity> subscriptions)  success,required TResult Function( PlanAssignmentModel plan)  detail,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case _UserPlansInitial():
return initial();case _UserPlansLoading():
return loading();case _UserPlansSuccess():
return success(_that.assigned,_that.requests,_that.subscriptions);case _UserPlansDetail():
return detail(_that.plan);case _UserPlansFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<PlanAssignmentModel> assigned,  List<PlanAssignmentModel> requests,  List<SubscriptionEntity> subscriptions)?  success,TResult? Function( PlanAssignmentModel plan)?  detail,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case _UserPlansInitial() when initial != null:
return initial();case _UserPlansLoading() when loading != null:
return loading();case _UserPlansSuccess() when success != null:
return success(_that.assigned,_that.requests,_that.subscriptions);case _UserPlansDetail() when detail != null:
return detail(_that.plan);case _UserPlansFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _UserPlansInitial implements UserPlansState {
  const _UserPlansInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserPlansInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserPlansState.initial()';
}


}




/// @nodoc


class _UserPlansLoading implements UserPlansState {
  const _UserPlansLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserPlansLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserPlansState.loading()';
}


}




/// @nodoc


class _UserPlansSuccess implements UserPlansState {
  const _UserPlansSuccess({required final  List<PlanAssignmentModel> assigned, required final  List<PlanAssignmentModel> requests, required final  List<SubscriptionEntity> subscriptions}): _assigned = assigned,_requests = requests,_subscriptions = subscriptions;
  

 final  List<PlanAssignmentModel> _assigned;
 List<PlanAssignmentModel> get assigned {
  if (_assigned is EqualUnmodifiableListView) return _assigned;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_assigned);
}

 final  List<PlanAssignmentModel> _requests;
 List<PlanAssignmentModel> get requests {
  if (_requests is EqualUnmodifiableListView) return _requests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requests);
}

 final  List<SubscriptionEntity> _subscriptions;
 List<SubscriptionEntity> get subscriptions {
  if (_subscriptions is EqualUnmodifiableListView) return _subscriptions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subscriptions);
}


/// Create a copy of UserPlansState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserPlansSuccessCopyWith<_UserPlansSuccess> get copyWith => __$UserPlansSuccessCopyWithImpl<_UserPlansSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserPlansSuccess&&const DeepCollectionEquality().equals(other._assigned, _assigned)&&const DeepCollectionEquality().equals(other._requests, _requests)&&const DeepCollectionEquality().equals(other._subscriptions, _subscriptions));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_assigned),const DeepCollectionEquality().hash(_requests),const DeepCollectionEquality().hash(_subscriptions));

@override
String toString() {
  return 'UserPlansState.success(assigned: $assigned, requests: $requests, subscriptions: $subscriptions)';
}


}

/// @nodoc
abstract mixin class _$UserPlansSuccessCopyWith<$Res> implements $UserPlansStateCopyWith<$Res> {
  factory _$UserPlansSuccessCopyWith(_UserPlansSuccess value, $Res Function(_UserPlansSuccess) _then) = __$UserPlansSuccessCopyWithImpl;
@useResult
$Res call({
 List<PlanAssignmentModel> assigned, List<PlanAssignmentModel> requests, List<SubscriptionEntity> subscriptions
});




}
/// @nodoc
class __$UserPlansSuccessCopyWithImpl<$Res>
    implements _$UserPlansSuccessCopyWith<$Res> {
  __$UserPlansSuccessCopyWithImpl(this._self, this._then);

  final _UserPlansSuccess _self;
  final $Res Function(_UserPlansSuccess) _then;

/// Create a copy of UserPlansState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? assigned = null,Object? requests = null,Object? subscriptions = null,}) {
  return _then(_UserPlansSuccess(
assigned: null == assigned ? _self._assigned : assigned // ignore: cast_nullable_to_non_nullable
as List<PlanAssignmentModel>,requests: null == requests ? _self._requests : requests // ignore: cast_nullable_to_non_nullable
as List<PlanAssignmentModel>,subscriptions: null == subscriptions ? _self._subscriptions : subscriptions // ignore: cast_nullable_to_non_nullable
as List<SubscriptionEntity>,
  ));
}


}

/// @nodoc


class _UserPlansDetail implements UserPlansState {
  const _UserPlansDetail(this.plan);
  

 final  PlanAssignmentModel plan;

/// Create a copy of UserPlansState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserPlansDetailCopyWith<_UserPlansDetail> get copyWith => __$UserPlansDetailCopyWithImpl<_UserPlansDetail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserPlansDetail&&(identical(other.plan, plan) || other.plan == plan));
}


@override
int get hashCode => Object.hash(runtimeType,plan);

@override
String toString() {
  return 'UserPlansState.detail(plan: $plan)';
}


}

/// @nodoc
abstract mixin class _$UserPlansDetailCopyWith<$Res> implements $UserPlansStateCopyWith<$Res> {
  factory _$UserPlansDetailCopyWith(_UserPlansDetail value, $Res Function(_UserPlansDetail) _then) = __$UserPlansDetailCopyWithImpl;
@useResult
$Res call({
 PlanAssignmentModel plan
});




}
/// @nodoc
class __$UserPlansDetailCopyWithImpl<$Res>
    implements _$UserPlansDetailCopyWith<$Res> {
  __$UserPlansDetailCopyWithImpl(this._self, this._then);

  final _UserPlansDetail _self;
  final $Res Function(_UserPlansDetail) _then;

/// Create a copy of UserPlansState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? plan = null,}) {
  return _then(_UserPlansDetail(
null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as PlanAssignmentModel,
  ));
}


}

/// @nodoc


class _UserPlansFailure implements UserPlansState {
  const _UserPlansFailure(this.message);
  

 final  String message;

/// Create a copy of UserPlansState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserPlansFailureCopyWith<_UserPlansFailure> get copyWith => __$UserPlansFailureCopyWithImpl<_UserPlansFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserPlansFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'UserPlansState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$UserPlansFailureCopyWith<$Res> implements $UserPlansStateCopyWith<$Res> {
  factory _$UserPlansFailureCopyWith(_UserPlansFailure value, $Res Function(_UserPlansFailure) _then) = __$UserPlansFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$UserPlansFailureCopyWithImpl<$Res>
    implements _$UserPlansFailureCopyWith<$Res> {
  __$UserPlansFailureCopyWithImpl(this._self, this._then);

  final _UserPlansFailure _self;
  final $Res Function(_UserPlansFailure) _then;

/// Create a copy of UserPlansState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_UserPlansFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
