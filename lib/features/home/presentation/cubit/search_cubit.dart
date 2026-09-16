import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/apis/pagination_meta.dart';
import 'package:fitlink_user/features/auth/domain/entities/specialization_entity.dart';
import 'package:fitlink_user/features/auth/domain/repositories/auth_repository.dart';
import 'package:fitlink_user/features/home/domain/models/coach_model.dart';
import 'package:fitlink_user/features/marketplace/domain/repositories/marketplace_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchState {
  const SearchState({
    this.query = '',
    this.recentSearches = const [],
    this.activeFilters = const [],
    this.results = const [],
    this.isSearching = false,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.errorMessage,
    this.meta = const PaginationMeta(),
    this.specializations = const [],
  });

  final String query;
  final List<String> recentSearches;
  final List<String> activeFilters;
  final List<CoachModel> results;
  final bool isSearching;
  final bool isLoading;
  final bool isLoadingMore;
  final String? errorMessage;
  final PaginationMeta meta;
  final List<SpecializationEntity> specializations;

  SearchState copyWith({
    String? query,
    List<String>? recentSearches,
    List<String>? activeFilters,
    List<CoachModel>? results,
    bool? isSearching,
    bool? isLoading,
    bool? isLoadingMore,
    String? errorMessage,
    bool clearError = false,
    PaginationMeta? meta,
    List<SpecializationEntity>? specializations,
  }) {
    return SearchState(
      query: query ?? this.query,
      recentSearches: recentSearches ?? this.recentSearches,
      activeFilters: activeFilters ?? this.activeFilters,
      results: results ?? this.results,
      isSearching: isSearching ?? this.isSearching,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      meta: meta ?? this.meta,
      specializations: specializations ?? this.specializations,
    );
  }
}

class SearchCubit extends Cubit<SearchState> {
  SearchCubit({
    required MarketplaceRepository marketplaceRepository,
    required AuthRepository authRepository,
  }) : _repository = marketplaceRepository,
       _authRepository = authRepository,
       super(const SearchState());

  final MarketplaceRepository _repository;
  final AuthRepository _authRepository;

  Future<void> loadSpecializations() async {
    if (state.specializations.isNotEmpty) return;
    final result = await _authRepository.getSpecializations();
    result.when(
      success: (data) => emit(state.copyWith(specializations: data)),
      failure: (_) {},
    );
  }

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
    submitSearch();
  }

  void clearFilters() {
    emit(state.copyWith(activeFilters: []));
    submitSearch();
  }

  void clearRecentSearches() {
    emit(state.copyWith(recentSearches: []));
  }

  void removeRecentSearch(String term) {
    emit(
      state.copyWith(
        recentSearches: state.recentSearches.where((s) => s != term).toList(),
      ),
    );
  }

  Future<void> submitSearch() async {
    final query = _effectiveQuery;
    final updatedRecent = query.isEmpty
        ? state.recentSearches
        : [
            query,
            ...state.recentSearches.where((s) => s != query),
          ].take(5).toList();

    emit(
      state.copyWith(
        recentSearches: updatedRecent,
        isSearching: true,
        isLoading: true,
        clearError: true,
      ),
    );
    await _fetch(page: 1, append: false);
  }

  Future<void> loadMore() async {
    if (!state.meta.hasMore || state.isLoadingMore || state.isLoading) return;
    emit(state.copyWith(isLoadingMore: true));
    await _fetch(page: state.meta.currentPage + 1, append: true);
  }

  void searchFromRecent(String term) {
    emit(state.copyWith(query: term));
    submitSearch();
  }

  void searchByCategory(String categoryName) {
    searchBySpecializations([
      SpecializationEntity(id: 0, name: categoryName),
    ]);
  }

  void searchBySpecializations(List<SpecializationEntity> selected) {
    final names = selected.map((item) => item.name).toList();
    emit(
      state.copyWith(
        query: names.length == 1 ? names.first : '',
        activeFilters: names,
      ),
    );
    submitSearch();
  }

  List<String> get defaultFilters => const [];

  String get _effectiveQuery {
    final query = state.query.trim();
    if (query.isNotEmpty) return query;
    if (state.activeFilters.isNotEmpty) return state.activeFilters.first;
    return '';
  }

  Future<void> _fetch({required int page, required bool append}) async {
    final filters = state.activeFilters;
    if (filters.length > 1 && !append) {
      await _fetchMergedSpecialties(filters);
      return;
    }

    final result = await _repository.listCoaches(
      search: _effectiveQuery.isEmpty ? null : _effectiveQuery,
      page: page,
    );
    result.when(
      success: (data) {
        emit(
          state.copyWith(
            results: append ? [...state.results, ...data.coaches] : data.coaches,
            meta: data.meta,
            isLoading: false,
            isLoadingMore: false,
            isSearching: true,
            clearError: true,
          ),
        );
      },
      failure: (error) {
        emit(
          state.copyWith(
            isLoading: false,
            isLoadingMore: false,
            errorMessage: error.message,
          ),
        );
      },
    );
  }

  Future<void> _fetchMergedSpecialties(List<String> filters) async {
    final results = await Future.wait(
      filters.map((name) => _repository.listCoaches(search: name, page: 1)),
    );
    final coaches = <String, CoachModel>{};
    String? error;
    var anySuccess = false;
    for (final result in results) {
      result.when(
        success: (data) {
          anySuccess = true;
          for (final coach in data.coaches) {
            coaches[coach.id] = coach;
          }
        },
        failure: (e) => error ??= e.message,
      );
    }
    if (!anySuccess) {
      emit(
        state.copyWith(
          isLoading: false,
          isLoadingMore: false,
          errorMessage: error,
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        results: coaches.values.toList(),
        meta: const PaginationMeta(),
        isLoading: false,
        isLoadingMore: false,
        isSearching: true,
        clearError: true,
      ),
    );
  }
}
