// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState()';
}


}

/// @nodoc
class $HomeStateCopyWith<$Res>  {
$HomeStateCopyWith(HomeState _, $Res Function(HomeState) __);
}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _HomeInitial value)?  initial,TResult Function( _HomeLoading value)?  loading,TResult Function( _HomeSuccess value)?  success,TResult Function( _HomeFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeInitial() when initial != null:
return initial(_that);case _HomeLoading() when loading != null:
return loading(_that);case _HomeSuccess() when success != null:
return success(_that);case _HomeFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _HomeInitial value)  initial,required TResult Function( _HomeLoading value)  loading,required TResult Function( _HomeSuccess value)  success,required TResult Function( _HomeFailure value)  failure,}){
final _that = this;
switch (_that) {
case _HomeInitial():
return initial(_that);case _HomeLoading():
return loading(_that);case _HomeSuccess():
return success(_that);case _HomeFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _HomeInitial value)?  initial,TResult? Function( _HomeLoading value)?  loading,TResult? Function( _HomeSuccess value)?  success,TResult? Function( _HomeFailure value)?  failure,}){
final _that = this;
switch (_that) {
case _HomeInitial() when initial != null:
return initial(_that);case _HomeLoading() when loading != null:
return loading(_that);case _HomeSuccess() when success != null:
return success(_that);case _HomeFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( String userName,  String? photoUrl,  String? goal,  int activeCoachesCount,  int activePlansCount,  List<CoachModel> coaches,  HomeTodayModel? today)?  success,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeInitial() when initial != null:
return initial();case _HomeLoading() when loading != null:
return loading();case _HomeSuccess() when success != null:
return success(_that.userName,_that.photoUrl,_that.goal,_that.activeCoachesCount,_that.activePlansCount,_that.coaches,_that.today);case _HomeFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( String userName,  String? photoUrl,  String? goal,  int activeCoachesCount,  int activePlansCount,  List<CoachModel> coaches,  HomeTodayModel? today)  success,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case _HomeInitial():
return initial();case _HomeLoading():
return loading();case _HomeSuccess():
return success(_that.userName,_that.photoUrl,_that.goal,_that.activeCoachesCount,_that.activePlansCount,_that.coaches,_that.today);case _HomeFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( String userName,  String? photoUrl,  String? goal,  int activeCoachesCount,  int activePlansCount,  List<CoachModel> coaches,  HomeTodayModel? today)?  success,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case _HomeInitial() when initial != null:
return initial();case _HomeLoading() when loading != null:
return loading();case _HomeSuccess() when success != null:
return success(_that.userName,_that.photoUrl,_that.goal,_that.activeCoachesCount,_that.activePlansCount,_that.coaches,_that.today);case _HomeFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _HomeInitial implements HomeState {
  const _HomeInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState.initial()';
}


}




/// @nodoc


class _HomeLoading implements HomeState {
  const _HomeLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState.loading()';
}


}




/// @nodoc


class _HomeSuccess implements HomeState {
  const _HomeSuccess({required this.userName, this.photoUrl, this.goal, required this.activeCoachesCount, required this.activePlansCount, required final  List<CoachModel> coaches, this.today}): _coaches = coaches;
  

 final  String userName;
 final  String? photoUrl;
 final  String? goal;
 final  int activeCoachesCount;
 final  int activePlansCount;
 final  List<CoachModel> _coaches;
 List<CoachModel> get coaches {
  if (_coaches is EqualUnmodifiableListView) return _coaches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_coaches);
}

 final  HomeTodayModel? today;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeSuccessCopyWith<_HomeSuccess> get copyWith => __$HomeSuccessCopyWithImpl<_HomeSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeSuccess&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.goal, goal) || other.goal == goal)&&(identical(other.activeCoachesCount, activeCoachesCount) || other.activeCoachesCount == activeCoachesCount)&&(identical(other.activePlansCount, activePlansCount) || other.activePlansCount == activePlansCount)&&const DeepCollectionEquality().equals(other._coaches, _coaches)&&(identical(other.today, today) || other.today == today));
}


@override
int get hashCode => Object.hash(runtimeType,userName,photoUrl,goal,activeCoachesCount,activePlansCount,const DeepCollectionEquality().hash(_coaches),today);

@override
String toString() {
  return 'HomeState.success(userName: $userName, photoUrl: $photoUrl, goal: $goal, activeCoachesCount: $activeCoachesCount, activePlansCount: $activePlansCount, coaches: $coaches, today: $today)';
}


}

/// @nodoc
abstract mixin class _$HomeSuccessCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeSuccessCopyWith(_HomeSuccess value, $Res Function(_HomeSuccess) _then) = __$HomeSuccessCopyWithImpl;
@useResult
$Res call({
 String userName, String? photoUrl, String? goal, int activeCoachesCount, int activePlansCount, List<CoachModel> coaches, HomeTodayModel? today
});




}
/// @nodoc
class __$HomeSuccessCopyWithImpl<$Res>
    implements _$HomeSuccessCopyWith<$Res> {
  __$HomeSuccessCopyWithImpl(this._self, this._then);

  final _HomeSuccess _self;
  final $Res Function(_HomeSuccess) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userName = null,Object? photoUrl = freezed,Object? goal = freezed,Object? activeCoachesCount = null,Object? activePlansCount = null,Object? coaches = null,Object? today = freezed,}) {
  return _then(_HomeSuccess(
userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,goal: freezed == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as String?,activeCoachesCount: null == activeCoachesCount ? _self.activeCoachesCount : activeCoachesCount // ignore: cast_nullable_to_non_nullable
as int,activePlansCount: null == activePlansCount ? _self.activePlansCount : activePlansCount // ignore: cast_nullable_to_non_nullable
as int,coaches: null == coaches ? _self._coaches : coaches // ignore: cast_nullable_to_non_nullable
as List<CoachModel>,today: freezed == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as HomeTodayModel?,
  ));
}


}

/// @nodoc


class _HomeFailure implements HomeState {
  const _HomeFailure(this.message);
  

 final  String message;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeFailureCopyWith<_HomeFailure> get copyWith => __$HomeFailureCopyWithImpl<_HomeFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'HomeState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$HomeFailureCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeFailureCopyWith(_HomeFailure value, $Res Function(_HomeFailure) _then) = __$HomeFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$HomeFailureCopyWithImpl<$Res>
    implements _$HomeFailureCopyWith<$Res> {
  __$HomeFailureCopyWithImpl(this._self, this._then);

  final _HomeFailure _self;
  final $Res Function(_HomeFailure) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_HomeFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
