// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState()';
}


}

/// @nodoc
class $ProfileStateCopyWith<$Res>  {
$ProfileStateCopyWith(ProfileState _, $Res Function(ProfileState) __);
}


/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ProfileInitial value)?  initial,TResult Function( _ProfileLoading value)?  loading,TResult Function( _ProfileSaving value)?  saving,TResult Function( _ProfileDeleting value)?  deleting,TResult Function( _ProfileSuccess value)?  success,TResult Function( _ProfileDeleted value)?  deleted,TResult Function( _ProfileFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileInitial() when initial != null:
return initial(_that);case _ProfileLoading() when loading != null:
return loading(_that);case _ProfileSaving() when saving != null:
return saving(_that);case _ProfileDeleting() when deleting != null:
return deleting(_that);case _ProfileSuccess() when success != null:
return success(_that);case _ProfileDeleted() when deleted != null:
return deleted(_that);case _ProfileFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ProfileInitial value)  initial,required TResult Function( _ProfileLoading value)  loading,required TResult Function( _ProfileSaving value)  saving,required TResult Function( _ProfileDeleting value)  deleting,required TResult Function( _ProfileSuccess value)  success,required TResult Function( _ProfileDeleted value)  deleted,required TResult Function( _ProfileFailure value)  failure,}){
final _that = this;
switch (_that) {
case _ProfileInitial():
return initial(_that);case _ProfileLoading():
return loading(_that);case _ProfileSaving():
return saving(_that);case _ProfileDeleting():
return deleting(_that);case _ProfileSuccess():
return success(_that);case _ProfileDeleted():
return deleted(_that);case _ProfileFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ProfileInitial value)?  initial,TResult? Function( _ProfileLoading value)?  loading,TResult? Function( _ProfileSaving value)?  saving,TResult? Function( _ProfileDeleting value)?  deleting,TResult? Function( _ProfileSuccess value)?  success,TResult? Function( _ProfileDeleted value)?  deleted,TResult? Function( _ProfileFailure value)?  failure,}){
final _that = this;
switch (_that) {
case _ProfileInitial() when initial != null:
return initial(_that);case _ProfileLoading() when loading != null:
return loading(_that);case _ProfileSaving() when saving != null:
return saving(_that);case _ProfileDeleting() when deleting != null:
return deleting(_that);case _ProfileSuccess() when success != null:
return success(_that);case _ProfileDeleted() when deleted != null:
return deleted(_that);case _ProfileFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  saving,TResult Function()?  deleting,TResult Function( UserEntity user,  String? message,  AppMessage? messageCode)?  success,TResult Function()?  deleted,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileInitial() when initial != null:
return initial();case _ProfileLoading() when loading != null:
return loading();case _ProfileSaving() when saving != null:
return saving();case _ProfileDeleting() when deleting != null:
return deleting();case _ProfileSuccess() when success != null:
return success(_that.user,_that.message,_that.messageCode);case _ProfileDeleted() when deleted != null:
return deleted();case _ProfileFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  saving,required TResult Function()  deleting,required TResult Function( UserEntity user,  String? message,  AppMessage? messageCode)  success,required TResult Function()  deleted,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case _ProfileInitial():
return initial();case _ProfileLoading():
return loading();case _ProfileSaving():
return saving();case _ProfileDeleting():
return deleting();case _ProfileSuccess():
return success(_that.user,_that.message,_that.messageCode);case _ProfileDeleted():
return deleted();case _ProfileFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  saving,TResult? Function()?  deleting,TResult? Function( UserEntity user,  String? message,  AppMessage? messageCode)?  success,TResult? Function()?  deleted,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case _ProfileInitial() when initial != null:
return initial();case _ProfileLoading() when loading != null:
return loading();case _ProfileSaving() when saving != null:
return saving();case _ProfileDeleting() when deleting != null:
return deleting();case _ProfileSuccess() when success != null:
return success(_that.user,_that.message,_that.messageCode);case _ProfileDeleted() when deleted != null:
return deleted();case _ProfileFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileInitial implements ProfileState {
  const _ProfileInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState.initial()';
}


}




/// @nodoc


class _ProfileLoading implements ProfileState {
  const _ProfileLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState.loading()';
}


}




/// @nodoc


class _ProfileSaving implements ProfileState {
  const _ProfileSaving();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileSaving);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState.saving()';
}


}




/// @nodoc


class _ProfileDeleting implements ProfileState {
  const _ProfileDeleting();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileDeleting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState.deleting()';
}


}




/// @nodoc


class _ProfileSuccess implements ProfileState {
  const _ProfileSuccess(this.user, {this.message, this.messageCode});
  

 final  UserEntity user;
 final  String? message;
 final  AppMessage? messageCode;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileSuccessCopyWith<_ProfileSuccess> get copyWith => __$ProfileSuccessCopyWithImpl<_ProfileSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileSuccess&&(identical(other.user, user) || other.user == user)&&(identical(other.message, message) || other.message == message)&&(identical(other.messageCode, messageCode) || other.messageCode == messageCode));
}


@override
int get hashCode => Object.hash(runtimeType,user,message,messageCode);

@override
String toString() {
  return 'ProfileState.success(user: $user, message: $message, messageCode: $messageCode)';
}


}

/// @nodoc
abstract mixin class _$ProfileSuccessCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileSuccessCopyWith(_ProfileSuccess value, $Res Function(_ProfileSuccess) _then) = __$ProfileSuccessCopyWithImpl;
@useResult
$Res call({
 UserEntity user, String? message, AppMessage? messageCode
});




}
/// @nodoc
class __$ProfileSuccessCopyWithImpl<$Res>
    implements _$ProfileSuccessCopyWith<$Res> {
  __$ProfileSuccessCopyWithImpl(this._self, this._then);

  final _ProfileSuccess _self;
  final $Res Function(_ProfileSuccess) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,Object? message = freezed,Object? messageCode = freezed,}) {
  return _then(_ProfileSuccess(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,messageCode: freezed == messageCode ? _self.messageCode : messageCode // ignore: cast_nullable_to_non_nullable
as AppMessage?,
  ));
}


}

/// @nodoc


class _ProfileDeleted implements ProfileState {
  const _ProfileDeleted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileDeleted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState.deleted()';
}


}




/// @nodoc


class _ProfileFailure implements ProfileState {
  const _ProfileFailure(this.message);
  

 final  String message;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileFailureCopyWith<_ProfileFailure> get copyWith => __$ProfileFailureCopyWithImpl<_ProfileFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ProfileState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ProfileFailureCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileFailureCopyWith(_ProfileFailure value, $Res Function(_ProfileFailure) _then) = __$ProfileFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ProfileFailureCopyWithImpl<$Res>
    implements _$ProfileFailureCopyWith<$Res> {
  __$ProfileFailureCopyWithImpl(this._self, this._then);

  final _ProfileFailure _self;
  final $Res Function(_ProfileFailure) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ProfileFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
