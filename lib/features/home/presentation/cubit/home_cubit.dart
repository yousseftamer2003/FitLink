import 'package:bloc/bloc.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/home/domain/models/coach_model.dart';
import 'package:fitlink_user/features/marketplace/domain/repositories/marketplace_repository.dart';
import 'package:fitlink_user/features/plans/data/models/plan_models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_state.dart';
part 'home_cubit.freezed.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required MarketplaceRepository marketplaceRepository})
      : _repository = marketplaceRepository,
        super(const HomeState.initial());

  final MarketplaceRepository _repository;

  Future<void> load() async {
    emit(const HomeState.loading());
    final result = await _repository.getHome();
    result.when(
      success: (data) => emit(
        HomeState.success(
          userName: data.userName,
          photoUrl: data.photoUrl,
          goal: data.goal,
          activeCoachesCount: data.activeCoachesCount,
          activePlansCount: data.activePlansCount,
          coaches: data.coaches,
          today: data.today,
        ),
      ),
      failure: (error) => emit(HomeState.failure(error.message)),
    );
  }
}
