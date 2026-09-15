import 'package:fitlink_user/features/coach_workspace/domain/mock_coach_workspace_data.dart';
import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CoachWorkspaceCubit extends Cubit<CoachWorkspaceState> {
  CoachWorkspaceCubit()
      : super(
          CoachWorkspaceState(
            profile: MockCoachWorkspaceData.profile,
            plans: List<CoachPlan>.from(MockCoachWorkspaceData.plans),
            requests:
                List<CoachPlanRequest>.from(MockCoachWorkspaceData.requests),
            clients: List<CoachClient>.from(MockCoachWorkspaceData.clients),
          ),
        );

  void setPlanFilter(CoachPlanFilter filter) {
    if (state.planFilter == filter) return;
    emit(state.copyWith(planFilter: filter));
  }

  void setRequestFilter(CoachRequestFilter filter) {
    if (state.requestFilter == filter) return;
    emit(state.copyWith(requestFilter: filter));
  }

  void setClientQuery(String query) {
    emit(state.copyWith(clientQuery: query));
  }

  Future<void> refresh() async {
    emit(state.copyWith(isRefreshing: true));
    await Future<void>.delayed(const Duration(milliseconds: 400));
    emit(state.copyWith(isRefreshing: false));
  }

  void acceptRequest(String requestId, {String? startedAt}) {
    final request = state.requestById(requestId);
    if (request == null || request.status != CoachAssignmentStatus.pending) {
      return;
    }

    final updatedRequests = state.requests
        .map(
          (item) => item.id == requestId
              ? item.copyWith(status: CoachAssignmentStatus.active)
              : item,
        )
        .toList();

    final alreadyClient =
        state.clients.any((client) => client.id == request.clientId);
    final plan = state.planById(request.planId);
    final clients = alreadyClient
        ? state.clients
        : [
            ...state.clients,
            CoachClient(
              id: request.clientId,
              name: request.clientName,
              planTitle: request.planTitle,
              goal: request.clientGoal,
              currentDay: 1,
              durationDays: plan?.durationDays ?? 28,
              status: CoachAssignmentStatus.active,
              startedAtLabel: startedAt == null ? 'Starts today' : 'Starts $startedAt',
            ),
          ];

    emit(state.copyWith(requests: updatedRequests, clients: clients));
  }

  void rejectRequest(String requestId) {
    final request = state.requestById(requestId);
    if (request == null || request.status != CoachAssignmentStatus.pending) {
      return;
    }

    emit(
      state.copyWith(
        requests: state.requests
            .map(
              (item) => item.id == requestId
                  ? item.copyWith(status: CoachAssignmentStatus.rejected)
                  : item,
            )
            .toList(),
      ),
    );
  }

  void upsertPlan(CoachPlan plan) {
    final exists = state.plans.any((item) => item.id == plan.id);
    final plans = exists
        ? state.plans.map((item) => item.id == plan.id ? plan : item).toList()
        : [plan, ...state.plans];
    emit(state.copyWith(plans: plans));
  }

  void deletePlan(String planId) {
    emit(
      state.copyWith(
        plans: state.plans.where((plan) => plan.id != planId).toList(),
      ),
    );
  }

  void addMeal(String planId, CoachPlanMeal meal) {
    final plan = state.planById(planId);
    if (plan == null) return;
    upsertPlan(plan.copyWith(meals: [...plan.meals, meal]));
  }

  void addExercise(String planId, CoachPlanExercise exercise) {
    final plan = state.planById(planId);
    if (plan == null) return;
    upsertPlan(plan.copyWith(exercises: [...plan.exercises, exercise]));
  }

  void updateProfile(CoachWorkspaceProfile profile) {
    emit(state.copyWith(profile: profile));
  }
}
