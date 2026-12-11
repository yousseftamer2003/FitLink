// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_thread_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatThreadState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatThreadState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatThreadState()';
}


}

/// @nodoc
class $ChatThreadStateCopyWith<$Res>  {
$ChatThreadStateCopyWith(ChatThreadState _, $Res Function(ChatThreadState) __);
}


/// Adds pattern-matching-related methods to [ChatThreadState].
extension ChatThreadStatePatterns on ChatThreadState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Failure value)?  failure,TResult Function( _Ready value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Failure() when failure != null:
return failure(_that);case _Ready() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Failure value)  failure,required TResult Function( _Ready value)  ready,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Failure():
return failure(_that);case _Ready():
return ready(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Failure value)?  failure,TResult? Function( _Ready value)?  ready,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Failure() when failure != null:
return failure(_that);case _Ready() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( String message,  AppMessage? code)?  failure,TResult Function( String currentUserId,  String peerName,  List<ChatMessageEntity> messages,  ConversationEntity? conversation,  String? receiverId,  String? peerPhotoUrl,  bool sending,  String? sendError,  String? liveError,  int currentPage,  int lastPage,  bool loadingOlder,  AppMessage? sendErrorCode)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Failure() when failure != null:
return failure(_that.message,_that.code);case _Ready() when ready != null:
return ready(_that.currentUserId,_that.peerName,_that.messages,_that.conversation,_that.receiverId,_that.peerPhotoUrl,_that.sending,_that.sendError,_that.liveError,_that.currentPage,_that.lastPage,_that.loadingOlder,_that.sendErrorCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( String message,  AppMessage? code)  failure,required TResult Function( String currentUserId,  String peerName,  List<ChatMessageEntity> messages,  ConversationEntity? conversation,  String? receiverId,  String? peerPhotoUrl,  bool sending,  String? sendError,  String? liveError,  int currentPage,  int lastPage,  bool loadingOlder,  AppMessage? sendErrorCode)  ready,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Failure():
return failure(_that.message,_that.code);case _Ready():
return ready(_that.currentUserId,_that.peerName,_that.messages,_that.conversation,_that.receiverId,_that.peerPhotoUrl,_that.sending,_that.sendError,_that.liveError,_that.currentPage,_that.lastPage,_that.loadingOlder,_that.sendErrorCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( String message,  AppMessage? code)?  failure,TResult? Function( String currentUserId,  String peerName,  List<ChatMessageEntity> messages,  ConversationEntity? conversation,  String? receiverId,  String? peerPhotoUrl,  bool sending,  String? sendError,  String? liveError,  int currentPage,  int lastPage,  bool loadingOlder,  AppMessage? sendErrorCode)?  ready,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Failure() when failure != null:
return failure(_that.message,_that.code);case _Ready() when ready != null:
return ready(_that.currentUserId,_that.peerName,_that.messages,_that.conversation,_that.receiverId,_that.peerPhotoUrl,_that.sending,_that.sendError,_that.liveError,_that.currentPage,_that.lastPage,_that.loadingOlder,_that.sendErrorCode);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ChatThreadState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatThreadState.initial()';
}


}




/// @nodoc


class _Loading implements ChatThreadState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatThreadState.loading()';
}


}




/// @nodoc


class _Failure implements ChatThreadState {
  const _Failure(this.message, {this.code});
  

 final  String message;
 final  AppMessage? code;

/// Create a copy of ChatThreadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailureCopyWith<_Failure> get copyWith => __$FailureCopyWithImpl<_Failure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Failure&&(identical(other.message, message) || other.message == message)&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode => Object.hash(runtimeType,message,code);

@override
String toString() {
  return 'ChatThreadState.failure(message: $message, code: $code)';
}


}

/// @nodoc
abstract mixin class _$FailureCopyWith<$Res> implements $ChatThreadStateCopyWith<$Res> {
  factory _$FailureCopyWith(_Failure value, $Res Function(_Failure) _then) = __$FailureCopyWithImpl;
@useResult
$Res call({
 String message, AppMessage? code
});




}
/// @nodoc
class __$FailureCopyWithImpl<$Res>
    implements _$FailureCopyWith<$Res> {
  __$FailureCopyWithImpl(this._self, this._then);

  final _Failure _self;
  final $Res Function(_Failure) _then;

/// Create a copy of ChatThreadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? code = freezed,}) {
  return _then(_Failure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as AppMessage?,
  ));
}


}

/// @nodoc


class _Ready implements ChatThreadState {
  const _Ready({required this.currentUserId, required this.peerName, required final  List<ChatMessageEntity> messages, this.conversation, this.receiverId, this.peerPhotoUrl, this.sending = false, this.sendError, this.liveError, this.currentPage = 1, this.lastPage = 1, this.loadingOlder = false, this.sendErrorCode}): _messages = messages;
  

 final  String currentUserId;
 final  String peerName;
 final  List<ChatMessageEntity> _messages;
 List<ChatMessageEntity> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

 final  ConversationEntity? conversation;
 final  String? receiverId;
 final  String? peerPhotoUrl;
@JsonKey() final  bool sending;
 final  String? sendError;
 final  String? liveError;
@JsonKey() final  int currentPage;
@JsonKey() final  int lastPage;
@JsonKey() final  bool loadingOlder;
 final  AppMessage? sendErrorCode;

/// Create a copy of ChatThreadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadyCopyWith<_Ready> get copyWith => __$ReadyCopyWithImpl<_Ready>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ready&&(identical(other.currentUserId, currentUserId) || other.currentUserId == currentUserId)&&(identical(other.peerName, peerName) || other.peerName == peerName)&&const DeepCollectionEquality().equals(other._messages, _messages)&&(identical(other.conversation, conversation) || other.conversation == conversation)&&(identical(other.receiverId, receiverId) || other.receiverId == receiverId)&&(identical(other.peerPhotoUrl, peerPhotoUrl) || other.peerPhotoUrl == peerPhotoUrl)&&(identical(other.sending, sending) || other.sending == sending)&&(identical(other.sendError, sendError) || other.sendError == sendError)&&(identical(other.liveError, liveError) || other.liveError == liveError)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage)&&(identical(other.loadingOlder, loadingOlder) || other.loadingOlder == loadingOlder)&&(identical(other.sendErrorCode, sendErrorCode) || other.sendErrorCode == sendErrorCode));
}


@override
int get hashCode => Object.hash(runtimeType,currentUserId,peerName,const DeepCollectionEquality().hash(_messages),conversation,receiverId,peerPhotoUrl,sending,sendError,liveError,currentPage,lastPage,loadingOlder,sendErrorCode);

@override
String toString() {
  return 'ChatThreadState.ready(currentUserId: $currentUserId, peerName: $peerName, messages: $messages, conversation: $conversation, receiverId: $receiverId, peerPhotoUrl: $peerPhotoUrl, sending: $sending, sendError: $sendError, liveError: $liveError, currentPage: $currentPage, lastPage: $lastPage, loadingOlder: $loadingOlder, sendErrorCode: $sendErrorCode)';
}


}

/// @nodoc
abstract mixin class _$ReadyCopyWith<$Res> implements $ChatThreadStateCopyWith<$Res> {
  factory _$ReadyCopyWith(_Ready value, $Res Function(_Ready) _then) = __$ReadyCopyWithImpl;
@useResult
$Res call({
 String currentUserId, String peerName, List<ChatMessageEntity> messages, ConversationEntity? conversation, String? receiverId, String? peerPhotoUrl, bool sending, String? sendError, String? liveError, int currentPage, int lastPage, bool loadingOlder, AppMessage? sendErrorCode
});




}
/// @nodoc
class __$ReadyCopyWithImpl<$Res>
    implements _$ReadyCopyWith<$Res> {
  __$ReadyCopyWithImpl(this._self, this._then);

  final _Ready _self;
  final $Res Function(_Ready) _then;

/// Create a copy of ChatThreadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? currentUserId = null,Object? peerName = null,Object? messages = null,Object? conversation = freezed,Object? receiverId = freezed,Object? peerPhotoUrl = freezed,Object? sending = null,Object? sendError = freezed,Object? liveError = freezed,Object? currentPage = null,Object? lastPage = null,Object? loadingOlder = null,Object? sendErrorCode = freezed,}) {
  return _then(_Ready(
currentUserId: null == currentUserId ? _self.currentUserId : currentUserId // ignore: cast_nullable_to_non_nullable
as String,peerName: null == peerName ? _self.peerName : peerName // ignore: cast_nullable_to_non_nullable
as String,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<ChatMessageEntity>,conversation: freezed == conversation ? _self.conversation : conversation // ignore: cast_nullable_to_non_nullable
as ConversationEntity?,receiverId: freezed == receiverId ? _self.receiverId : receiverId // ignore: cast_nullable_to_non_nullable
as String?,peerPhotoUrl: freezed == peerPhotoUrl ? _self.peerPhotoUrl : peerPhotoUrl // ignore: cast_nullable_to_non_nullable
as String?,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,sendError: freezed == sendError ? _self.sendError : sendError // ignore: cast_nullable_to_non_nullable
as String?,liveError: freezed == liveError ? _self.liveError : liveError // ignore: cast_nullable_to_non_nullable
as String?,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,loadingOlder: null == loadingOlder ? _self.loadingOlder : loadingOlder // ignore: cast_nullable_to_non_nullable
as bool,sendErrorCode: freezed == sendErrorCode ? _self.sendErrorCode : sendErrorCode // ignore: cast_nullable_to_non_nullable
as AppMessage?,
  ));
}


}

// dart format on
