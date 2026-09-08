import 'package:fitlink_user/features/home/domain/mock_home_data.dart';
import 'package:fitlink_user/features/home/domain/models/coach_model.dart';
import 'package:fitlink_user/features/home/domain/models/coaches_browse_filter.dart';
import 'package:fitlink_user/features/home/presentation/cubit/coaches_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CoachesCubit extends Cubit<CoachesState> {
  CoachesCubit()
      : super(
          CoachesState(
            coaches: List<CoachModel>.from(MockHomeData.coaches),
          ),
        );

  void setFilter(CoachesBrowseFilter filter) {
    if (state.filter == filter) return;
    emit(state.copyWith(filter: filter));
  }

  void toggleFavorite(String coachId) {
    final next = Set<String>.from(state.favoriteIds);
    if (!next.add(coachId)) {
      next.remove(coachId);
    }
    emit(state.copyWith(favoriteIds: next));
  }

  Future<void> refresh() async {
    emit(state.copyWith(isRefreshing: true));
    await Future<void>.delayed(const Duration(milliseconds: 400));
    emit(
      state.copyWith(
        coaches: List<CoachModel>.from(MockHomeData.coaches),
        isRefreshing: false,
      ),
    );
  }
}
