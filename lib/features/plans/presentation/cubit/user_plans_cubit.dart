import 'package:bloc/bloc.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/plans/data/models/plan_models.dart';
import 'package:fitlink_user/features/plans/domain/repositories/plans_repository.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_plans_state.dart';
part 'user_plans_cubit.freezed.dart';

class UserPlansCubit extends Cubit<UserPlansState> {
  UserPlansCubit({required UserPlansRepository userPlansRepository})
      : _repository = userPlansRepository,
        super(const UserPlansState.initial());

  final UserPlansRepository _repository;

  Future<void> load() async {
    emit(const UserPlansState.loading());
    final assigned = await _repository.listAssignedPlans();
    final requests = await _repository.listPlanRequests();
    assigned.when(
      success: (plans) {
        requests.when(
          success: (pending) => emit(
            UserPlansState.success(assigned: plans, requests: pending),
          ),
          failure: (error) => emit(UserPlansState.failure(error.message)),
        );
      },
      failure: (error) => emit(UserPlansState.failure(error.message)),
    );
  }

  Future<void> loadDetail(String planId) async {
    emit(const UserPlansState.loading());
    final result = await _repository.getAssignedPlan(planId);
    result.when(
      success: (plan) => emit(UserPlansState.detail(plan)),
      failure: (error) => emit(UserPlansState.failure(error.message)),
    );
  }
}
