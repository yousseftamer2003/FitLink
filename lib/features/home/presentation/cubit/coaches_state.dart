import 'package:fitlink_user/features/home/domain/models/coach_model.dart';
import 'package:fitlink_user/features/home/domain/models/coaches_browse_filter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'coaches_state.freezed.dart';

@freezed
abstract class CoachesState with _$CoachesState {
  const CoachesState._();

  const factory CoachesState({
    @Default([]) List<CoachModel> coaches,
    @Default(CoachesBrowseFilter.all) CoachesBrowseFilter filter,
    @Default({}) Set<String> favoriteIds,
    @Default(false) bool isRefreshing,
  }) = _CoachesState;

  List<CoachModel> get visibleCoaches {
    switch (filter) {
      case CoachesBrowseFilter.all:
        return coaches;
      case CoachesBrowseFilter.topRated:
        return coaches.where((c) => c.isTopRated).toList();
      case CoachesBrowseFilter.online:
        return coaches.where((c) => c.isOnline).toList();
      case CoachesBrowseFilter.inPerson:
        return coaches.where((c) => c.isInPerson).toList();
      case CoachesBrowseFilter.strength:
        return _matchSpecialty(const ['strength', 'muscle', 'powerlift', 'hiit']);
      case CoachesBrowseFilter.yoga:
        return _matchSpecialty(const ['yoga', 'mindfulness', 'mobility']);
      case CoachesBrowseFilter.boxing:
        return _matchSpecialty(const ['boxing', 'combat']);
      case CoachesBrowseFilter.nutrition:
        return _matchSpecialty(const ['nutrition', 'weight loss']);
      case CoachesBrowseFilter.crossfit:
        return _matchSpecialty(const ['crossfit']);
      case CoachesBrowseFilter.calisthenics:
        return _matchSpecialty(const ['calisthenics']);
    }
  }

  List<CoachModel> _matchSpecialty(List<String> needles) {
    return coaches.where((c) {
      final haystack = '${c.specialty} ${c.headline ?? ''} ${c.bio ?? ''}'
          .toLowerCase();
      return needles.any(haystack.contains);
    }).toList();
  }

  bool isFavorite(String coachId) => favoriteIds.contains(coachId);
}
