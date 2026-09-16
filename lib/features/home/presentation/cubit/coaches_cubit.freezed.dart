// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coaches_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoachesState {

 List<CoachModel> get coaches; CoachesBrowseFilter get filter; Set<int> get selectedSpecializationIds; Set<String> get favoriteIds; bool get isRefreshing; bool get isLoading; bool get isLoadingMore; String? get errorMessage; PaginationMeta get meta;
/// Create a copy of CoachesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachesStateCopyWith<CoachesState> get copyWith => _$CoachesStateCopyWithImpl<CoachesState>(this as CoachesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachesState&&const DeepCollectionEquality().equals(other.coaches, coaches)&&(identical(other.filter, filter) || other.filter == filter)&&const DeepCollectionEquality().equals(other.selectedSpecializationIds, selectedSpecializationIds)&&const DeepCollectionEquality().equals(other.favoriteIds, favoriteIds)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.meta, meta) || other.meta == meta));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(coaches),filter,const DeepCollectionEquality().hash(selectedSpecializationIds),const DeepCollectionEquality().hash(favoriteIds),isRefreshing,isLoading,isLoadingMore,errorMessage,meta);

@override
String toString() {
  return 'CoachesState(coaches: $coaches, filter: $filter, selectedSpecializationIds: $selectedSpecializationIds, favoriteIds: $favoriteIds, isRefreshing: $isRefreshing, isLoading: $isLoading, isLoadingMore: $isLoadingMore, errorMessage: $errorMessage, meta: $meta)';
}


}

/// @nodoc
abstract mixin class $CoachesStateCopyWith<$Res>  {
  factory $CoachesStateCopyWith(CoachesState value, $Res Function(CoachesState) _then) = _$CoachesStateCopyWithImpl;
@useResult
$Res call({
 List<CoachModel> coaches, CoachesBrowseFilter filter, Set<int> selectedSpecializationIds, Set<String> favoriteIds, bool isRefreshing, bool isLoading, bool isLoadingMore, String? errorMessage, PaginationMeta meta
});




}
/// @nodoc
class _$CoachesStateCopyWithImpl<$Res>
    implements $CoachesStateCopyWith<$Res> {
  _$CoachesStateCopyWithImpl(this._self, this._then);

  final CoachesState _self;
  final $Res Function(CoachesState) _then;

/// Create a copy of CoachesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? coaches = null,Object? filter = null,Object? selectedSpecializationIds = null,Object? favoriteIds = null,Object? isRefreshing = null,Object? isLoading = null,Object? isLoadingMore = null,Object? errorMessage = freezed,Object? meta = null,}) {
  return _then(_self.copyWith(
coaches: null == coaches ? _self.coaches : coaches // ignore: cast_nullable_to_non_nullable
as List<CoachModel>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CoachesBrowseFilter,selectedSpecializationIds: null == selectedSpecializationIds ? _self.selectedSpecializationIds : selectedSpecializationIds // ignore: cast_nullable_to_non_nullable
as Set<int>,favoriteIds: null == favoriteIds ? _self.favoriteIds : favoriteIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as PaginationMeta,
  ));
}

}


/// Adds pattern-matching-related methods to [CoachesState].
extension CoachesStatePatterns on CoachesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachesState value)  $default,){
final _that = this;
switch (_that) {
case _CoachesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachesState value)?  $default,){
final _that = this;
switch (_that) {
case _CoachesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CoachModel> coaches,  CoachesBrowseFilter filter,  Set<int> selectedSpecializationIds,  Set<String> favoriteIds,  bool isRefreshing,  bool isLoading,  bool isLoadingMore,  String? errorMessage,  PaginationMeta meta)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachesState() when $default != null:
return $default(_that.coaches,_that.filter,_that.selectedSpecializationIds,_that.favoriteIds,_that.isRefreshing,_that.isLoading,_that.isLoadingMore,_that.errorMessage,_that.meta);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CoachModel> coaches,  CoachesBrowseFilter filter,  Set<int> selectedSpecializationIds,  Set<String> favoriteIds,  bool isRefreshing,  bool isLoading,  bool isLoadingMore,  String? errorMessage,  PaginationMeta meta)  $default,) {final _that = this;
switch (_that) {
case _CoachesState():
return $default(_that.coaches,_that.filter,_that.selectedSpecializationIds,_that.favoriteIds,_that.isRefreshing,_that.isLoading,_that.isLoadingMore,_that.errorMessage,_that.meta);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CoachModel> coaches,  CoachesBrowseFilter filter,  Set<int> selectedSpecializationIds,  Set<String> favoriteIds,  bool isRefreshing,  bool isLoading,  bool isLoadingMore,  String? errorMessage,  PaginationMeta meta)?  $default,) {final _that = this;
switch (_that) {
case _CoachesState() when $default != null:
return $default(_that.coaches,_that.filter,_that.selectedSpecializationIds,_that.favoriteIds,_that.isRefreshing,_that.isLoading,_that.isLoadingMore,_that.errorMessage,_that.meta);case _:
  return null;

}
}

}

/// @nodoc


class _CoachesState extends CoachesState {
  const _CoachesState({final  List<CoachModel> coaches = const [], this.filter = CoachesBrowseFilter.all, final  Set<int> selectedSpecializationIds = const {}, final  Set<String> favoriteIds = const {}, this.isRefreshing = false, this.isLoading = false, this.isLoadingMore = false, this.errorMessage, this.meta = const PaginationMeta()}): _coaches = coaches,_selectedSpecializationIds = selectedSpecializationIds,_favoriteIds = favoriteIds,super._();
  

 final  List<CoachModel> _coaches;
@override@JsonKey() List<CoachModel> get coaches {
  if (_coaches is EqualUnmodifiableListView) return _coaches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_coaches);
}

@override@JsonKey() final  CoachesBrowseFilter filter;
 final  Set<int> _selectedSpecializationIds;
@override@JsonKey() Set<int> get selectedSpecializationIds {
  if (_selectedSpecializationIds is EqualUnmodifiableSetView) return _selectedSpecializationIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_selectedSpecializationIds);
}

 final  Set<String> _favoriteIds;
@override@JsonKey() Set<String> get favoriteIds {
  if (_favoriteIds is EqualUnmodifiableSetView) return _favoriteIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_favoriteIds);
}

@override@JsonKey() final  bool isRefreshing;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isLoadingMore;
@override final  String? errorMessage;
@override@JsonKey() final  PaginationMeta meta;

/// Create a copy of CoachesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachesStateCopyWith<_CoachesState> get copyWith => __$CoachesStateCopyWithImpl<_CoachesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachesState&&const DeepCollectionEquality().equals(other._coaches, _coaches)&&(identical(other.filter, filter) || other.filter == filter)&&const DeepCollectionEquality().equals(other._selectedSpecializationIds, _selectedSpecializationIds)&&const DeepCollectionEquality().equals(other._favoriteIds, _favoriteIds)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.meta, meta) || other.meta == meta));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_coaches),filter,const DeepCollectionEquality().hash(_selectedSpecializationIds),const DeepCollectionEquality().hash(_favoriteIds),isRefreshing,isLoading,isLoadingMore,errorMessage,meta);

@override
String toString() {
  return 'CoachesState(coaches: $coaches, filter: $filter, selectedSpecializationIds: $selectedSpecializationIds, favoriteIds: $favoriteIds, isRefreshing: $isRefreshing, isLoading: $isLoading, isLoadingMore: $isLoadingMore, errorMessage: $errorMessage, meta: $meta)';
}


}

/// @nodoc
abstract mixin class _$CoachesStateCopyWith<$Res> implements $CoachesStateCopyWith<$Res> {
  factory _$CoachesStateCopyWith(_CoachesState value, $Res Function(_CoachesState) _then) = __$CoachesStateCopyWithImpl;
@override @useResult
$Res call({
 List<CoachModel> coaches, CoachesBrowseFilter filter, Set<int> selectedSpecializationIds, Set<String> favoriteIds, bool isRefreshing, bool isLoading, bool isLoadingMore, String? errorMessage, PaginationMeta meta
});




}
/// @nodoc
class __$CoachesStateCopyWithImpl<$Res>
    implements _$CoachesStateCopyWith<$Res> {
  __$CoachesStateCopyWithImpl(this._self, this._then);

  final _CoachesState _self;
  final $Res Function(_CoachesState) _then;

/// Create a copy of CoachesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? coaches = null,Object? filter = null,Object? selectedSpecializationIds = null,Object? favoriteIds = null,Object? isRefreshing = null,Object? isLoading = null,Object? isLoadingMore = null,Object? errorMessage = freezed,Object? meta = null,}) {
  return _then(_CoachesState(
coaches: null == coaches ? _self._coaches : coaches // ignore: cast_nullable_to_non_nullable
as List<CoachModel>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CoachesBrowseFilter,selectedSpecializationIds: null == selectedSpecializationIds ? _self._selectedSpecializationIds : selectedSpecializationIds // ignore: cast_nullable_to_non_nullable
as Set<int>,favoriteIds: null == favoriteIds ? _self._favoriteIds : favoriteIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as PaginationMeta,
  ));
}


}

// dart format on
