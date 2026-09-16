import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/apis/pagination_meta.dart';
import 'package:fitlink_user/features/home/domain/models/coach_model.dart';
import 'package:fitlink_user/features/home/domain/models/coaches_browse_filter.dart';
import 'package:fitlink_user/features/marketplace/domain/repositories/marketplace_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'coaches_state.dart';
part 'coaches_cubit.freezed.dart';

class CoachesCubit extends Cubit<CoachesState> {
  CoachesCubit({required MarketplaceRepository marketplaceRepository})
      : _repository = marketplaceRepository,
        super(const CoachesState());

  final MarketplaceRepository _repository;

  void setFilter(CoachesBrowseFilter filter) {
    if (state.filter == filter) return;
    emit(state.copyWith(filter: filter));
  }

  void toggleSpecialization(int specializationId) {
    final next = Set<int>.from(state.selectedSpecializationIds);
    if (!next.add(specializationId)) {
      next.remove(specializationId);
    }
    emit(state.copyWith(selectedSpecializationIds: next));
  }

  void resetFilters() {
    emit(
      state.copyWith(
        filter: CoachesBrowseFilter.all,
        selectedSpecializationIds: {},
      ),
    );
  }

  void toggleFavorite(String coachId) {
    final next = Set<String>.from(state.favoriteIds);
    if (!next.add(coachId)) {
      next.remove(coachId);
    }
    emit(state.copyWith(favoriteIds: next));
  }

  Future<void> load({bool refresh = false}) async {
    emit(
      state.copyWith(
        isRefreshing: refresh,
        isLoading: !refresh && state.coaches.isEmpty,
        errorMessage: null,
      ),
    );
    final result = await _repository.listCoaches(page: 1);
    result.when(
      success: (data) => emit(
        state.copyWith(
          coaches: data.coaches,
          meta: data.meta,
          isRefreshing: false,
          isLoading: false,
          errorMessage: null,
        ),
      ),
      failure: (error) => emit(
        state.copyWith(
          isRefreshing: false,
          isLoading: false,
          errorMessage: error.message,
        ),
      ),
    );
  }

  Future<void> loadMore() async {
    if (!state.meta.hasMore || state.isLoadingMore) return;
    emit(state.copyWith(isLoadingMore: true));
    final result = await _repository.listCoaches(
      page: state.meta.currentPage + 1,
    );
    result.when(
      success: (data) => emit(
        state.copyWith(
          coaches: [...state.coaches, ...data.coaches],
          meta: data.meta,
          isLoadingMore: false,
        ),
      ),
      failure: (error) => emit(
        state.copyWith(isLoadingMore: false, errorMessage: error.message),
      ),
    );
  }

  Future<void> refresh() => load(refresh: true);
}
