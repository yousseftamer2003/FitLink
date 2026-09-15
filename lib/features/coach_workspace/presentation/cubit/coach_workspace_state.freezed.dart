// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coach_workspace_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoachWorkspaceState {

 CoachWorkspaceProfile get profile; List<CoachPlan> get plans; List<CoachPlanRequest> get requests; List<CoachClient> get clients; CoachPlanFilter get planFilter; CoachRequestFilter get requestFilter; String get clientQuery; bool get isRefreshing;
/// Create a copy of CoachWorkspaceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachWorkspaceStateCopyWith<CoachWorkspaceState> get copyWith => _$CoachWorkspaceStateCopyWithImpl<CoachWorkspaceState>(this as CoachWorkspaceState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachWorkspaceState&&(identical(other.profile, profile) || other.profile == profile)&&const DeepCollectionEquality().equals(other.plans, plans)&&const DeepCollectionEquality().equals(other.requests, requests)&&const DeepCollectionEquality().equals(other.clients, clients)&&(identical(other.planFilter, planFilter) || other.planFilter == planFilter)&&(identical(other.requestFilter, requestFilter) || other.requestFilter == requestFilter)&&(identical(other.clientQuery, clientQuery) || other.clientQuery == clientQuery)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing));
}


@override
int get hashCode => Object.hash(runtimeType,profile,const DeepCollectionEquality().hash(plans),const DeepCollectionEquality().hash(requests),const DeepCollectionEquality().hash(clients),planFilter,requestFilter,clientQuery,isRefreshing);

@override
String toString() {
  return 'CoachWorkspaceState(profile: $profile, plans: $plans, requests: $requests, clients: $clients, planFilter: $planFilter, requestFilter: $requestFilter, clientQuery: $clientQuery, isRefreshing: $isRefreshing)';
}


}

/// @nodoc
abstract mixin class $CoachWorkspaceStateCopyWith<$Res>  {
  factory $CoachWorkspaceStateCopyWith(CoachWorkspaceState value, $Res Function(CoachWorkspaceState) _then) = _$CoachWorkspaceStateCopyWithImpl;
@useResult
$Res call({
 CoachWorkspaceProfile profile, List<CoachPlan> plans, List<CoachPlanRequest> requests, List<CoachClient> clients, CoachPlanFilter planFilter, CoachRequestFilter requestFilter, String clientQuery, bool isRefreshing
});




}
/// @nodoc
class _$CoachWorkspaceStateCopyWithImpl<$Res>
    implements $CoachWorkspaceStateCopyWith<$Res> {
  _$CoachWorkspaceStateCopyWithImpl(this._self, this._then);

  final CoachWorkspaceState _self;
  final $Res Function(CoachWorkspaceState) _then;

/// Create a copy of CoachWorkspaceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? profile = null,Object? plans = null,Object? requests = null,Object? clients = null,Object? planFilter = null,Object? requestFilter = null,Object? clientQuery = null,Object? isRefreshing = null,}) {
  return _then(_self.copyWith(
profile: null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as CoachWorkspaceProfile,plans: null == plans ? _self.plans : plans // ignore: cast_nullable_to_non_nullable
as List<CoachPlan>,requests: null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as List<CoachPlanRequest>,clients: null == clients ? _self.clients : clients // ignore: cast_nullable_to_non_nullable
as List<CoachClient>,planFilter: null == planFilter ? _self.planFilter : planFilter // ignore: cast_nullable_to_non_nullable
as CoachPlanFilter,requestFilter: null == requestFilter ? _self.requestFilter : requestFilter // ignore: cast_nullable_to_non_nullable
as CoachRequestFilter,clientQuery: null == clientQuery ? _self.clientQuery : clientQuery // ignore: cast_nullable_to_non_nullable
as String,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CoachWorkspaceState].
extension CoachWorkspaceStatePatterns on CoachWorkspaceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachWorkspaceState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachWorkspaceState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachWorkspaceState value)  $default,){
final _that = this;
switch (_that) {
case _CoachWorkspaceState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachWorkspaceState value)?  $default,){
final _that = this;
switch (_that) {
case _CoachWorkspaceState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CoachWorkspaceProfile profile,  List<CoachPlan> plans,  List<CoachPlanRequest> requests,  List<CoachClient> clients,  CoachPlanFilter planFilter,  CoachRequestFilter requestFilter,  String clientQuery,  bool isRefreshing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachWorkspaceState() when $default != null:
return $default(_that.profile,_that.plans,_that.requests,_that.clients,_that.planFilter,_that.requestFilter,_that.clientQuery,_that.isRefreshing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CoachWorkspaceProfile profile,  List<CoachPlan> plans,  List<CoachPlanRequest> requests,  List<CoachClient> clients,  CoachPlanFilter planFilter,  CoachRequestFilter requestFilter,  String clientQuery,  bool isRefreshing)  $default,) {final _that = this;
switch (_that) {
case _CoachWorkspaceState():
return $default(_that.profile,_that.plans,_that.requests,_that.clients,_that.planFilter,_that.requestFilter,_that.clientQuery,_that.isRefreshing);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CoachWorkspaceProfile profile,  List<CoachPlan> plans,  List<CoachPlanRequest> requests,  List<CoachClient> clients,  CoachPlanFilter planFilter,  CoachRequestFilter requestFilter,  String clientQuery,  bool isRefreshing)?  $default,) {final _that = this;
switch (_that) {
case _CoachWorkspaceState() when $default != null:
return $default(_that.profile,_that.plans,_that.requests,_that.clients,_that.planFilter,_that.requestFilter,_that.clientQuery,_that.isRefreshing);case _:
  return null;

}
}

}

/// @nodoc


class _CoachWorkspaceState extends CoachWorkspaceState {
  const _CoachWorkspaceState({required this.profile, final  List<CoachPlan> plans = const [], final  List<CoachPlanRequest> requests = const [], final  List<CoachClient> clients = const [], this.planFilter = CoachPlanFilter.all, this.requestFilter = CoachRequestFilter.pending, this.clientQuery = '', this.isRefreshing = false}): _plans = plans,_requests = requests,_clients = clients,super._();
  

@override final  CoachWorkspaceProfile profile;
 final  List<CoachPlan> _plans;
@override@JsonKey() List<CoachPlan> get plans {
  if (_plans is EqualUnmodifiableListView) return _plans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_plans);
}

 final  List<CoachPlanRequest> _requests;
@override@JsonKey() List<CoachPlanRequest> get requests {
  if (_requests is EqualUnmodifiableListView) return _requests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requests);
}

 final  List<CoachClient> _clients;
@override@JsonKey() List<CoachClient> get clients {
  if (_clients is EqualUnmodifiableListView) return _clients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clients);
}

@override@JsonKey() final  CoachPlanFilter planFilter;
@override@JsonKey() final  CoachRequestFilter requestFilter;
@override@JsonKey() final  String clientQuery;
@override@JsonKey() final  bool isRefreshing;

/// Create a copy of CoachWorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachWorkspaceStateCopyWith<_CoachWorkspaceState> get copyWith => __$CoachWorkspaceStateCopyWithImpl<_CoachWorkspaceState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachWorkspaceState&&(identical(other.profile, profile) || other.profile == profile)&&const DeepCollectionEquality().equals(other._plans, _plans)&&const DeepCollectionEquality().equals(other._requests, _requests)&&const DeepCollectionEquality().equals(other._clients, _clients)&&(identical(other.planFilter, planFilter) || other.planFilter == planFilter)&&(identical(other.requestFilter, requestFilter) || other.requestFilter == requestFilter)&&(identical(other.clientQuery, clientQuery) || other.clientQuery == clientQuery)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing));
}


@override
int get hashCode => Object.hash(runtimeType,profile,const DeepCollectionEquality().hash(_plans),const DeepCollectionEquality().hash(_requests),const DeepCollectionEquality().hash(_clients),planFilter,requestFilter,clientQuery,isRefreshing);

@override
String toString() {
  return 'CoachWorkspaceState(profile: $profile, plans: $plans, requests: $requests, clients: $clients, planFilter: $planFilter, requestFilter: $requestFilter, clientQuery: $clientQuery, isRefreshing: $isRefreshing)';
}


}

/// @nodoc
abstract mixin class _$CoachWorkspaceStateCopyWith<$Res> implements $CoachWorkspaceStateCopyWith<$Res> {
  factory _$CoachWorkspaceStateCopyWith(_CoachWorkspaceState value, $Res Function(_CoachWorkspaceState) _then) = __$CoachWorkspaceStateCopyWithImpl;
@override @useResult
$Res call({
 CoachWorkspaceProfile profile, List<CoachPlan> plans, List<CoachPlanRequest> requests, List<CoachClient> clients, CoachPlanFilter planFilter, CoachRequestFilter requestFilter, String clientQuery, bool isRefreshing
});




}
/// @nodoc
class __$CoachWorkspaceStateCopyWithImpl<$Res>
    implements _$CoachWorkspaceStateCopyWith<$Res> {
  __$CoachWorkspaceStateCopyWithImpl(this._self, this._then);

  final _CoachWorkspaceState _self;
  final $Res Function(_CoachWorkspaceState) _then;

/// Create a copy of CoachWorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? profile = null,Object? plans = null,Object? requests = null,Object? clients = null,Object? planFilter = null,Object? requestFilter = null,Object? clientQuery = null,Object? isRefreshing = null,}) {
  return _then(_CoachWorkspaceState(
profile: null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as CoachWorkspaceProfile,plans: null == plans ? _self._plans : plans // ignore: cast_nullable_to_non_nullable
as List<CoachPlan>,requests: null == requests ? _self._requests : requests // ignore: cast_nullable_to_non_nullable
as List<CoachPlanRequest>,clients: null == clients ? _self._clients : clients // ignore: cast_nullable_to_non_nullable
as List<CoachClient>,planFilter: null == planFilter ? _self.planFilter : planFilter // ignore: cast_nullable_to_non_nullable
as CoachPlanFilter,requestFilter: null == requestFilter ? _self.requestFilter : requestFilter // ignore: cast_nullable_to_non_nullable
as CoachRequestFilter,clientQuery: null == clientQuery ? _self.clientQuery : clientQuery // ignore: cast_nullable_to_non_nullable
as String,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
