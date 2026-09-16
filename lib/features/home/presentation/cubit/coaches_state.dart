part of 'coaches_cubit.dart';

@freezed
abstract class CoachesState with _$CoachesState {
  const CoachesState._();

  const factory CoachesState({
    @Default([]) List<CoachModel> coaches,
    @Default(CoachesBrowseFilter.all) CoachesBrowseFilter filter,
    @Default({}) Set<int> selectedSpecializationIds,
    @Default({}) Set<String> favoriteIds,
    @Default(false) bool isRefreshing,
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    String? errorMessage,
    @Default(PaginationMeta()) PaginationMeta meta,
  }) = _CoachesState;

  List<CoachModel> visibleCoaches({List<String> specialtyNames = const []}) {
    final byMode = switch (filter) {
      CoachesBrowseFilter.all => coaches,
      CoachesBrowseFilter.topRated =>
        coaches.where((c) => c.isTopRated).toList(),
      CoachesBrowseFilter.online => coaches.where((c) => c.isOnline).toList(),
      CoachesBrowseFilter.inPerson =>
        coaches.where((c) => c.isInPerson).toList(),
    };
    if (specialtyNames.isEmpty) return byMode;
    final needles = specialtyNames.map((name) => name.toLowerCase()).toList();
    return byMode.where((c) {
      final haystack = '${c.specialty} ${c.headline ?? ''} ${c.bio ?? ''}'
          .toLowerCase();
      return needles.any(haystack.contains);
    }).toList();
  }

  bool isFavorite(String coachId) => favoriteIds.contains(coachId);
}
