import 'package:fitlink_user/features/home/domain/mock_home_data.dart';
import 'package:fitlink_user/features/home/presentation/cubit/search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit()
      : super(
          SearchState(
            recentSearches: List<String>.from(MockHomeData.recentSearches),
          ),
        );

  void setQuery(String query) {
    emit(state.copyWith(query: query));
  }

  void addFilter(String filter) {
    if (state.activeFilters.contains(filter)) return;
    emit(state.copyWith(activeFilters: [...state.activeFilters, filter]));
  }

  void removeFilter(String filter) {
    emit(
      state.copyWith(
        activeFilters: state.activeFilters.where((f) => f != filter).toList(),
      ),
    );
  }

  void clearFilters() {
    emit(state.copyWith(activeFilters: []));
  }

  void clearRecentSearches() {
    emit(state.copyWith(recentSearches: []));
  }

  void removeRecentSearch(String term) {
    emit(
      state.copyWith(
        recentSearches:
            state.recentSearches.where((s) => s != term).toList(),
      ),
    );
  }

  void submitSearch() {
    final query = state.query.trim();
    if (query.isEmpty) return;

    final updatedRecent = [
      query,
      ...state.recentSearches.where((s) => s != query),
    ].take(5).toList();

    final results = MockHomeData.searchCoaches(
      query,
      filters: state.activeFilters,
    );

    emit(
      state.copyWith(
        recentSearches: updatedRecent,
        results: results,
        isSearching: true,
      ),
    );
  }

  void searchFromRecent(String term) {
    emit(state.copyWith(query: term));
    submitSearch();
  }

  void searchByCategory(String categoryName) {
    emit(state.copyWith(query: categoryName, activeFilters: [categoryName]));
    submitSearch();
  }

  List<String> get defaultFilters => const ['Strength Training', 'Online'];
}
