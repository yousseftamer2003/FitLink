import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/apis/pagination_meta.dart';
import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';
import 'package:fitlink_user/features/plans/data/models/plan_models.dart';

class PlanListPage {
  const PlanListPage({required this.plans, required this.meta});

  final List<CoachPlan> plans;
  final PaginationMeta meta;
}

abstract class UserPlansRepository {
  Future<ApiResult<List<PlanAssignmentModel>>> listAssignedPlans();

  Future<ApiResult<PlanAssignmentModel>> getAssignedPlan(String planId);

  Future<ApiResult<List<PlanAssignmentModel>>> listPlanRequests();

  Future<ApiResult<PlanAssignmentModel>> requestPlan(String planId);
}

abstract class CoachPlansRepository {
  Future<ApiResult<PlanListPage>> listPlans({int page = 1});

  Future<ApiResult<CoachPlan>> getPlan(String planId);

  Future<ApiResult<CoachPlan>> createPlan({
    required String title,
    required double price,
    String? description,
    String? goal,
    int? durationDays,
    String? experienceLevel,
    required CoachPlanStatus status,
    String? notes,
  });

  Future<ApiResult<CoachPlan>> updatePlan(CoachPlan plan);

  Future<ApiResult<void>> deletePlan(String planId);

  Future<ApiResult<void>> addMeal(String planId, CoachPlanMeal meal);

  Future<ApiResult<void>> addExercise(String planId, CoachPlanExercise exercise);

  Future<ApiResult<List<CoachPlanRequest>>> listRequests();

  Future<ApiResult<PlanAssignmentModel>> acceptRequest({
    required String assignmentId,
    String? startedAt,
  });

  Future<ApiResult<void>> rejectRequest(String assignmentId);
}
