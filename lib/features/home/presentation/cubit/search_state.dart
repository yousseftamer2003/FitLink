import 'package:fitlink_user/features/home/domain/models/coach_model.dart';

class SearchState {
  const SearchState({
    this.query = '',
    this.recentSearches = const [],
    this.activeFilters = const [],
    this.results = const [],
    this.isSearching = false,
  });

  final String query;
  final List<String> recentSearches;
  final List<String> activeFilters;
  final List<CoachModel> results;
  final bool isSearching;

  SearchState copyWith({
    String? query,
    List<String>? recentSearches,
    List<String>? activeFilters,
    List<CoachModel>? results,
    bool? isSearching,
  }) {
    return SearchState(
      query: query ?? this.query,
      recentSearches: recentSearches ?? this.recentSearches,
      activeFilters: activeFilters ?? this.activeFilters,
      results: results ?? this.results,
      isSearching: isSearching ?? this.isSearching,
    );
  }
}
