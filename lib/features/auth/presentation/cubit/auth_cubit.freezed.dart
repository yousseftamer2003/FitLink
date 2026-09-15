// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState()';
}


}

/// @nodoc
class $AuthStateCopyWith<$Res>  {
$AuthStateCopyWith(AuthState _, $Res Function(AuthState) __);
}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _LoginLoading value)?  loginLoading,TResult Function( _LoginSuccess value)?  loginSuccess,TResult Function( _LoginFailure value)?  loginFailure,TResult Function( _RegisterLoading value)?  registerLoading,TResult Function( _RegisterSuccess value)?  registerSuccess,TResult Function( _RegisterFailure value)?  registerFailure,TResult Function( _RegisterCoachLoading value)?  registerCoachLoading,TResult Function( _RegisterCoachSuccess value)?  registerCoachSuccess,TResult Function( _RegisterCoachFailure value)?  registerCoachFailure,TResult Function( _SpecializationsLoading value)?  specializationsLoading,TResult Function( _SpecializationsSuccess value)?  specializationsSuccess,TResult Function( _SpecializationsFailure value)?  specializationsFailure,TResult Function( _GetUserLoading value)?  getUserLoading,TResult Function( _GetUserSuccess value)?  getUserSuccess,TResult Function( _GetUserFailure value)?  getUserFailure,TResult Function( _LogoutLoading value)?  logoutLoading,TResult Function( _LogoutSuccess value)?  logoutSuccess,TResult Function( _LogoutFailure value)?  logoutFailure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _LoginLoading() when loginLoading != null:
return loginLoading(_that);case _LoginSuccess() when loginSuccess != null:
return loginSuccess(_that);case _LoginFailure() when loginFailure != null:
return loginFailure(_that);case _RegisterLoading() when registerLoading != null:
return registerLoading(_that);case _RegisterSuccess() when registerSuccess != null:
return registerSuccess(_that);case _RegisterFailure() when registerFailure != null:
return registerFailure(_that);case _RegisterCoachLoading() when registerCoachLoading != null:
return registerCoachLoading(_that);case _RegisterCoachSuccess() when registerCoachSuccess != null:
return registerCoachSuccess(_that);case _RegisterCoachFailure() when registerCoachFailure != null:
return registerCoachFailure(_that);case _SpecializationsLoading() when specializationsLoading != null:
return specializationsLoading(_that);case _SpecializationsSuccess() when specializationsSuccess != null:
return specializationsSuccess(_that);case _SpecializationsFailure() when specializationsFailure != null:
return specializationsFailure(_that);case _GetUserLoading() when getUserLoading != null:
return getUserLoading(_that);case _GetUserSuccess() when getUserSuccess != null:
return getUserSuccess(_that);case _GetUserFailure() when getUserFailure != null:
return getUserFailure(_that);case _LogoutLoading() when logoutLoading != null:
return logoutLoading(_that);case _LogoutSuccess() when logoutSuccess != null:
return logoutSuccess(_that);case _LogoutFailure() when logoutFailure != null:
return logoutFailure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _LoginLoading value)  loginLoading,required TResult Function( _LoginSuccess value)  loginSuccess,required TResult Function( _LoginFailure value)  loginFailure,required TResult Function( _RegisterLoading value)  registerLoading,required TResult Function( _RegisterSuccess value)  registerSuccess,required TResult Function( _RegisterFailure value)  registerFailure,required TResult Function( _RegisterCoachLoading value)  registerCoachLoading,required TResult Function( _RegisterCoachSuccess value)  registerCoachSuccess,required TResult Function( _RegisterCoachFailure value)  registerCoachFailure,required TResult Function( _SpecializationsLoading value)  specializationsLoading,required TResult Function( _SpecializationsSuccess value)  specializationsSuccess,required TResult Function( _SpecializationsFailure value)  specializationsFailure,required TResult Function( _GetUserLoading value)  getUserLoading,required TResult Function( _GetUserSuccess value)  getUserSuccess,required TResult Function( _GetUserFailure value)  getUserFailure,required TResult Function( _LogoutLoading value)  logoutLoading,required TResult Function( _LogoutSuccess value)  logoutSuccess,required TResult Function( _LogoutFailure value)  logoutFailure,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _LoginLoading():
return loginLoading(_that);case _LoginSuccess():
return loginSuccess(_that);case _LoginFailure():
return loginFailure(_that);case _RegisterLoading():
return registerLoading(_that);case _RegisterSuccess():
return registerSuccess(_that);case _RegisterFailure():
return registerFailure(_that);case _RegisterCoachLoading():
return registerCoachLoading(_that);case _RegisterCoachSuccess():
return registerCoachSuccess(_that);case _RegisterCoachFailure():
return registerCoachFailure(_that);case _SpecializationsLoading():
return specializationsLoading(_that);case _SpecializationsSuccess():
return specializationsSuccess(_that);case _SpecializationsFailure():
return specializationsFailure(_that);case _GetUserLoading():
return getUserLoading(_that);case _GetUserSuccess():
return getUserSuccess(_that);case _GetUserFailure():
return getUserFailure(_that);case _LogoutLoading():
return logoutLoading(_that);case _LogoutSuccess():
return logoutSuccess(_that);case _LogoutFailure():
return logoutFailure(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _LoginLoading value)?  loginLoading,TResult? Function( _LoginSuccess value)?  loginSuccess,TResult? Function( _LoginFailure value)?  loginFailure,TResult? Function( _RegisterLoading value)?  registerLoading,TResult? Function( _RegisterSuccess value)?  registerSuccess,TResult? Function( _RegisterFailure value)?  registerFailure,TResult? Function( _RegisterCoachLoading value)?  registerCoachLoading,TResult? Function( _RegisterCoachSuccess value)?  registerCoachSuccess,TResult? Function( _RegisterCoachFailure value)?  registerCoachFailure,TResult? Function( _SpecializationsLoading value)?  specializationsLoading,TResult? Function( _SpecializationsSuccess value)?  specializationsSuccess,TResult? Function( _SpecializationsFailure value)?  specializationsFailure,TResult? Function( _GetUserLoading value)?  getUserLoading,TResult? Function( _GetUserSuccess value)?  getUserSuccess,TResult? Function( _GetUserFailure value)?  getUserFailure,TResult? Function( _LogoutLoading value)?  logoutLoading,TResult? Function( _LogoutSuccess value)?  logoutSuccess,TResult? Function( _LogoutFailure value)?  logoutFailure,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _LoginLoading() when loginLoading != null:
return loginLoading(_that);case _LoginSuccess() when loginSuccess != null:
return loginSuccess(_that);case _LoginFailure() when loginFailure != null:
return loginFailure(_that);case _RegisterLoading() when registerLoading != null:
return registerLoading(_that);case _RegisterSuccess() when registerSuccess != null:
return registerSuccess(_that);case _RegisterFailure() when registerFailure != null:
return registerFailure(_that);case _RegisterCoachLoading() when registerCoachLoading != null:
return registerCoachLoading(_that);case _RegisterCoachSuccess() when registerCoachSuccess != null:
return registerCoachSuccess(_that);case _RegisterCoachFailure() when registerCoachFailure != null:
return registerCoachFailure(_that);case _SpecializationsLoading() when specializationsLoading != null:
return specializationsLoading(_that);case _SpecializationsSuccess() when specializationsSuccess != null:
return specializationsSuccess(_that);case _SpecializationsFailure() when specializationsFailure != null:
return specializationsFailure(_that);case _GetUserLoading() when getUserLoading != null:
return getUserLoading(_that);case _GetUserSuccess() when getUserSuccess != null:
return getUserSuccess(_that);case _GetUserFailure() when getUserFailure != null:
return getUserFailure(_that);case _LogoutLoading() when logoutLoading != null:
return logoutLoading(_that);case _LogoutSuccess() when logoutSuccess != null:
return logoutSuccess(_that);case _LogoutFailure() when logoutFailure != null:
return logoutFailure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loginLoading,TResult Function( UserEntity user)?  loginSuccess,TResult Function( String message)?  loginFailure,TResult Function()?  registerLoading,TResult Function( UserEntity user)?  registerSuccess,TResult Function( String message)?  registerFailure,TResult Function()?  registerCoachLoading,TResult Function( UserEntity user)?  registerCoachSuccess,TResult Function( String message)?  registerCoachFailure,TResult Function()?  specializationsLoading,TResult Function( List<SpecializationEntity> specializations)?  specializationsSuccess,TResult Function( String message)?  specializationsFailure,TResult Function()?  getUserLoading,TResult Function( UserEntity user)?  getUserSuccess,TResult Function( String message)?  getUserFailure,TResult Function()?  logoutLoading,TResult Function()?  logoutSuccess,TResult Function( String message)?  logoutFailure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _LoginLoading() when loginLoading != null:
return loginLoading();case _LoginSuccess() when loginSuccess != null:
return loginSuccess(_that.user);case _LoginFailure() when loginFailure != null:
return loginFailure(_that.message);case _RegisterLoading() when registerLoading != null:
return registerLoading();case _RegisterSuccess() when registerSuccess != null:
return registerSuccess(_that.user);case _RegisterFailure() when registerFailure != null:
return registerFailure(_that.message);case _RegisterCoachLoading() when registerCoachLoading != null:
return registerCoachLoading();case _RegisterCoachSuccess() when registerCoachSuccess != null:
return registerCoachSuccess(_that.user);case _RegisterCoachFailure() when registerCoachFailure != null:
return registerCoachFailure(_that.message);case _SpecializationsLoading() when specializationsLoading != null:
return specializationsLoading();case _SpecializationsSuccess() when specializationsSuccess != null:
return specializationsSuccess(_that.specializations);case _SpecializationsFailure() when specializationsFailure != null:
return specializationsFailure(_that.message);case _GetUserLoading() when getUserLoading != null:
return getUserLoading();case _GetUserSuccess() when getUserSuccess != null:
return getUserSuccess(_that.user);case _GetUserFailure() when getUserFailure != null:
return getUserFailure(_that.message);case _LogoutLoading() when logoutLoading != null:
return logoutLoading();case _LogoutSuccess() when logoutSuccess != null:
return logoutSuccess();case _LogoutFailure() when logoutFailure != null:
return logoutFailure(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loginLoading,required TResult Function( UserEntity user)  loginSuccess,required TResult Function( String message)  loginFailure,required TResult Function()  registerLoading,required TResult Function( UserEntity user)  registerSuccess,required TResult Function( String message)  registerFailure,required TResult Function()  registerCoachLoading,required TResult Function( UserEntity user)  registerCoachSuccess,required TResult Function( String message)  registerCoachFailure,required TResult Function()  specializationsLoading,required TResult Function( List<SpecializationEntity> specializations)  specializationsSuccess,required TResult Function( String message)  specializationsFailure,required TResult Function()  getUserLoading,required TResult Function( UserEntity user)  getUserSuccess,required TResult Function( String message)  getUserFailure,required TResult Function()  logoutLoading,required TResult Function()  logoutSuccess,required TResult Function( String message)  logoutFailure,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _LoginLoading():
return loginLoading();case _LoginSuccess():
return loginSuccess(_that.user);case _LoginFailure():
return loginFailure(_that.message);case _RegisterLoading():
return registerLoading();case _RegisterSuccess():
return registerSuccess(_that.user);case _RegisterFailure():
return registerFailure(_that.message);case _RegisterCoachLoading():
return registerCoachLoading();case _RegisterCoachSuccess():
return registerCoachSuccess(_that.user);case _RegisterCoachFailure():
return registerCoachFailure(_that.message);case _SpecializationsLoading():
return specializationsLoading();case _SpecializationsSuccess():
return specializationsSuccess(_that.specializations);case _SpecializationsFailure():
return specializationsFailure(_that.message);case _GetUserLoading():
return getUserLoading();case _GetUserSuccess():
return getUserSuccess(_that.user);case _GetUserFailure():
return getUserFailure(_that.message);case _LogoutLoading():
return logoutLoading();case _LogoutSuccess():
return logoutSuccess();case _LogoutFailure():
return logoutFailure(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loginLoading,TResult? Function( UserEntity user)?  loginSuccess,TResult? Function( String message)?  loginFailure,TResult? Function()?  registerLoading,TResult? Function( UserEntity user)?  registerSuccess,TResult? Function( String message)?  registerFailure,TResult? Function()?  registerCoachLoading,TResult? Function( UserEntity user)?  registerCoachSuccess,TResult? Function( String message)?  registerCoachFailure,TResult? Function()?  specializationsLoading,TResult? Function( List<SpecializationEntity> specializations)?  specializationsSuccess,TResult? Function( String message)?  specializationsFailure,TResult? Function()?  getUserLoading,TResult? Function( UserEntity user)?  getUserSuccess,TResult? Function( String message)?  getUserFailure,TResult? Function()?  logoutLoading,TResult? Function()?  logoutSuccess,TResult? Function( String message)?  logoutFailure,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _LoginLoading() when loginLoading != null:
return loginLoading();case _LoginSuccess() when loginSuccess != null:
return loginSuccess(_that.user);case _LoginFailure() when loginFailure != null:
return loginFailure(_that.message);case _RegisterLoading() when registerLoading != null:
return registerLoading();case _RegisterSuccess() when registerSuccess != null:
return registerSuccess(_that.user);case _RegisterFailure() when registerFailure != null:
return registerFailure(_that.message);case _RegisterCoachLoading() when registerCoachLoading != null:
return registerCoachLoading();case _RegisterCoachSuccess() when registerCoachSuccess != null:
return registerCoachSuccess(_that.user);case _RegisterCoachFailure() when registerCoachFailure != null:
return registerCoachFailure(_that.message);case _SpecializationsLoading() when specializationsLoading != null:
return specializationsLoading();case _SpecializationsSuccess() when specializationsSuccess != null:
return specializationsSuccess(_that.specializations);case _SpecializationsFailure() when specializationsFailure != null:
return specializationsFailure(_that.message);case _GetUserLoading() when getUserLoading != null:
return getUserLoading();case _GetUserSuccess() when getUserSuccess != null:
return getUserSuccess(_that.user);case _GetUserFailure() when getUserFailure != null:
return getUserFailure(_that.message);case _LogoutLoading() when logoutLoading != null:
return logoutLoading();case _LogoutSuccess() when logoutSuccess != null:
return logoutSuccess();case _LogoutFailure() when logoutFailure != null:
return logoutFailure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements AuthState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState.initial()';
}


}




/// @nodoc


class _LoginLoading implements AuthState {
  const _LoginLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState.loginLoading()';
}


}




/// @nodoc


class _LoginSuccess implements AuthState {
  const _LoginSuccess(this.user);
  

 final  UserEntity user;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginSuccessCopyWith<_LoginSuccess> get copyWith => __$LoginSuccessCopyWithImpl<_LoginSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginSuccess&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,user);

@override
String toString() {
  return 'AuthState.loginSuccess(user: $user)';
}


}

/// @nodoc
abstract mixin class _$LoginSuccessCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$LoginSuccessCopyWith(_LoginSuccess value, $Res Function(_LoginSuccess) _then) = __$LoginSuccessCopyWithImpl;
@useResult
$Res call({
 UserEntity user
});




}
/// @nodoc
class __$LoginSuccessCopyWithImpl<$Res>
    implements _$LoginSuccessCopyWith<$Res> {
  __$LoginSuccessCopyWithImpl(this._self, this._then);

  final _LoginSuccess _self;
  final $Res Function(_LoginSuccess) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(_LoginSuccess(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity,
  ));
}


}

/// @nodoc


class _LoginFailure implements AuthState {
  const _LoginFailure(this.message);
  

 final  String message;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginFailureCopyWith<_LoginFailure> get copyWith => __$LoginFailureCopyWithImpl<_LoginFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AuthState.loginFailure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$LoginFailureCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$LoginFailureCopyWith(_LoginFailure value, $Res Function(_LoginFailure) _then) = __$LoginFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$LoginFailureCopyWithImpl<$Res>
    implements _$LoginFailureCopyWith<$Res> {
  __$LoginFailureCopyWithImpl(this._self, this._then);

  final _LoginFailure _self;
  final $Res Function(_LoginFailure) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_LoginFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RegisterLoading implements AuthState {
  const _RegisterLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState.registerLoading()';
}


}




/// @nodoc


class _RegisterSuccess implements AuthState {
  const _RegisterSuccess(this.user);
  

 final  UserEntity user;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterSuccessCopyWith<_RegisterSuccess> get copyWith => __$RegisterSuccessCopyWithImpl<_RegisterSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterSuccess&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,user);

@override
String toString() {
  return 'AuthState.registerSuccess(user: $user)';
}


}

/// @nodoc
abstract mixin class _$RegisterSuccessCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$RegisterSuccessCopyWith(_RegisterSuccess value, $Res Function(_RegisterSuccess) _then) = __$RegisterSuccessCopyWithImpl;
@useResult
$Res call({
 UserEntity user
});




}
/// @nodoc
class __$RegisterSuccessCopyWithImpl<$Res>
    implements _$RegisterSuccessCopyWith<$Res> {
  __$RegisterSuccessCopyWithImpl(this._self, this._then);

  final _RegisterSuccess _self;
  final $Res Function(_RegisterSuccess) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(_RegisterSuccess(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity,
  ));
}


}

/// @nodoc


class _RegisterFailure implements AuthState {
  const _RegisterFailure(this.message);
  

 final  String message;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterFailureCopyWith<_RegisterFailure> get copyWith => __$RegisterFailureCopyWithImpl<_RegisterFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AuthState.registerFailure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$RegisterFailureCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$RegisterFailureCopyWith(_RegisterFailure value, $Res Function(_RegisterFailure) _then) = __$RegisterFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$RegisterFailureCopyWithImpl<$Res>
    implements _$RegisterFailureCopyWith<$Res> {
  __$RegisterFailureCopyWithImpl(this._self, this._then);

  final _RegisterFailure _self;
  final $Res Function(_RegisterFailure) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_RegisterFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RegisterCoachLoading implements AuthState {
  const _RegisterCoachLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterCoachLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState.registerCoachLoading()';
}


}




/// @nodoc


class _RegisterCoachSuccess implements AuthState {
  const _RegisterCoachSuccess(this.user);
  

 final  UserEntity user;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterCoachSuccessCopyWith<_RegisterCoachSuccess> get copyWith => __$RegisterCoachSuccessCopyWithImpl<_RegisterCoachSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterCoachSuccess&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,user);

@override
String toString() {
  return 'AuthState.registerCoachSuccess(user: $user)';
}


}

/// @nodoc
abstract mixin class _$RegisterCoachSuccessCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$RegisterCoachSuccessCopyWith(_RegisterCoachSuccess value, $Res Function(_RegisterCoachSuccess) _then) = __$RegisterCoachSuccessCopyWithImpl;
@useResult
$Res call({
 UserEntity user
});




}
/// @nodoc
class __$RegisterCoachSuccessCopyWithImpl<$Res>
    implements _$RegisterCoachSuccessCopyWith<$Res> {
  __$RegisterCoachSuccessCopyWithImpl(this._self, this._then);

  final _RegisterCoachSuccess _self;
  final $Res Function(_RegisterCoachSuccess) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(_RegisterCoachSuccess(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity,
  ));
}


}

/// @nodoc


class _RegisterCoachFailure implements AuthState {
  const _RegisterCoachFailure(this.message);
  

 final  String message;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterCoachFailureCopyWith<_RegisterCoachFailure> get copyWith => __$RegisterCoachFailureCopyWithImpl<_RegisterCoachFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterCoachFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AuthState.registerCoachFailure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$RegisterCoachFailureCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$RegisterCoachFailureCopyWith(_RegisterCoachFailure value, $Res Function(_RegisterCoachFailure) _then) = __$RegisterCoachFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$RegisterCoachFailureCopyWithImpl<$Res>
    implements _$RegisterCoachFailureCopyWith<$Res> {
  __$RegisterCoachFailureCopyWithImpl(this._self, this._then);

  final _RegisterCoachFailure _self;
  final $Res Function(_RegisterCoachFailure) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_RegisterCoachFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SpecializationsLoading implements AuthState {
  const _SpecializationsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpecializationsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState.specializationsLoading()';
}


}




/// @nodoc


class _SpecializationsSuccess implements AuthState {
  const _SpecializationsSuccess(final  List<SpecializationEntity> specializations): _specializations = specializations;
  

 final  List<SpecializationEntity> _specializations;
 List<SpecializationEntity> get specializations {
  if (_specializations is EqualUnmodifiableListView) return _specializations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specializations);
}


/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpecializationsSuccessCopyWith<_SpecializationsSuccess> get copyWith => __$SpecializationsSuccessCopyWithImpl<_SpecializationsSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpecializationsSuccess&&const DeepCollectionEquality().equals(other._specializations, _specializations));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_specializations));

@override
String toString() {
  return 'AuthState.specializationsSuccess(specializations: $specializations)';
}


}

/// @nodoc
abstract mixin class _$SpecializationsSuccessCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$SpecializationsSuccessCopyWith(_SpecializationsSuccess value, $Res Function(_SpecializationsSuccess) _then) = __$SpecializationsSuccessCopyWithImpl;
@useResult
$Res call({
 List<SpecializationEntity> specializations
});




}
/// @nodoc
class __$SpecializationsSuccessCopyWithImpl<$Res>
    implements _$SpecializationsSuccessCopyWith<$Res> {
  __$SpecializationsSuccessCopyWithImpl(this._self, this._then);

  final _SpecializationsSuccess _self;
  final $Res Function(_SpecializationsSuccess) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? specializations = null,}) {
  return _then(_SpecializationsSuccess(
null == specializations ? _self._specializations : specializations // ignore: cast_nullable_to_non_nullable
as List<SpecializationEntity>,
  ));
}


}

/// @nodoc


class _SpecializationsFailure implements AuthState {
  const _SpecializationsFailure(this.message);
  

 final  String message;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpecializationsFailureCopyWith<_SpecializationsFailure> get copyWith => __$SpecializationsFailureCopyWithImpl<_SpecializationsFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpecializationsFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AuthState.specializationsFailure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$SpecializationsFailureCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$SpecializationsFailureCopyWith(_SpecializationsFailure value, $Res Function(_SpecializationsFailure) _then) = __$SpecializationsFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$SpecializationsFailureCopyWithImpl<$Res>
    implements _$SpecializationsFailureCopyWith<$Res> {
  __$SpecializationsFailureCopyWithImpl(this._self, this._then);

  final _SpecializationsFailure _self;
  final $Res Function(_SpecializationsFailure) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_SpecializationsFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _GetUserLoading implements AuthState {
  const _GetUserLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetUserLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState.getUserLoading()';
}


}




/// @nodoc


class _GetUserSuccess implements AuthState {
  const _GetUserSuccess(this.user);
  

 final  UserEntity user;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetUserSuccessCopyWith<_GetUserSuccess> get copyWith => __$GetUserSuccessCopyWithImpl<_GetUserSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetUserSuccess&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,user);

@override
String toString() {
  return 'AuthState.getUserSuccess(user: $user)';
}


}

/// @nodoc
abstract mixin class _$GetUserSuccessCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$GetUserSuccessCopyWith(_GetUserSuccess value, $Res Function(_GetUserSuccess) _then) = __$GetUserSuccessCopyWithImpl;
@useResult
$Res call({
 UserEntity user
});




}
/// @nodoc
class __$GetUserSuccessCopyWithImpl<$Res>
    implements _$GetUserSuccessCopyWith<$Res> {
  __$GetUserSuccessCopyWithImpl(this._self, this._then);

  final _GetUserSuccess _self;
  final $Res Function(_GetUserSuccess) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(_GetUserSuccess(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity,
  ));
}


}

/// @nodoc


class _GetUserFailure implements AuthState {
  const _GetUserFailure(this.message);
  

 final  String message;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetUserFailureCopyWith<_GetUserFailure> get copyWith => __$GetUserFailureCopyWithImpl<_GetUserFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetUserFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AuthState.getUserFailure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$GetUserFailureCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$GetUserFailureCopyWith(_GetUserFailure value, $Res Function(_GetUserFailure) _then) = __$GetUserFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$GetUserFailureCopyWithImpl<$Res>
    implements _$GetUserFailureCopyWith<$Res> {
  __$GetUserFailureCopyWithImpl(this._self, this._then);

  final _GetUserFailure _self;
  final $Res Function(_GetUserFailure) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_GetUserFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _LogoutLoading implements AuthState {
  const _LogoutLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogoutLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState.logoutLoading()';
}


}




/// @nodoc


class _LogoutSuccess implements AuthState {
  const _LogoutSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogoutSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState.logoutSuccess()';
}


}




/// @nodoc


class _LogoutFailure implements AuthState {
  const _LogoutFailure(this.message);
  

 final  String message;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogoutFailureCopyWith<_LogoutFailure> get copyWith => __$LogoutFailureCopyWithImpl<_LogoutFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogoutFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AuthState.logoutFailure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$LogoutFailureCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$LogoutFailureCopyWith(_LogoutFailure value, $Res Function(_LogoutFailure) _then) = __$LogoutFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$LogoutFailureCopyWithImpl<$Res>
    implements _$LogoutFailureCopyWith<$Res> {
  __$LogoutFailureCopyWithImpl(this._self, this._then);

  final _LogoutFailure _self;
  final $Res Function(_LogoutFailure) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_LogoutFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
