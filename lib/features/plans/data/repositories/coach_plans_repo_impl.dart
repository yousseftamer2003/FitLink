import 'package:fitlink_user/core/apis/api_error_model.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/apis/pagination_meta.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/core/networking/safe_api_call.dart';
import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';
import 'package:fitlink_user/features/plans/data/models/plan_models.dart';
import 'package:fitlink_user/features/plans/data/services/plans_services.dart';
import 'package:fitlink_user/features/plans/domain/repositories/plans_repository.dart';

class CoachPlansRepoImpl implements CoachPlansRepository {
  CoachPlansRepoImpl({required CoachPlansServices coachPlansServices})
      : _services = coachPlansServices;

  final CoachPlansServices _services;

  @override
  Future<ApiResult<PlanListPage>> listPlans({int page = 1}) async {
    final result = await safeApiCall(() => _services.listPlans(page: page));
    return result.when(
      success: (response) {
        final plans = _parsePlans(response.data['plans']);
        final metaJson = response.data['meta'];
        final meta = metaJson is Map
            ? PaginationMeta.fromJson(Map<String, dynamic>.from(metaJson))
            : const PaginationMeta();
        return ApiResult.success(PlanListPage(plans: plans, meta: meta));
      },
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<CoachPlan>> getPlan(String planId) async {
    final result = await safeApiCall(() => _services.getPlan(planId));
    return result.when(
      success: (response) => _planFrom(response.data),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<CoachPlan>> createPlan({
    required String title,
    required double price,
    String? description,
    String? goal,
    int? durationDays,
    String? experienceLevel,
    required CoachPlanStatus status,
    String? notes,
  }) async {
    final result = await safeApiCall(
      () => _services.createPlan(
        StoreTrainingPlanRequestModel(
          title: title,
          price: price,
          description: description,
          goal: goal,
          durationDays: durationDays,
          experienceLevel: experienceLevel,
          status: planStatusToApi(status),
          notes: notes,
        ),
      ),
    );
    return result.when(
      success: (response) => _planFrom(response.data),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<CoachPlan>> updatePlan(CoachPlan plan) async {
    final result = await safeApiCall(
      () => _services.updatePlan(
        plan.id,
        UpdateTrainingPlanRequestModel(
          title: plan.title,
          description: plan.description,
          goal: plan.goal,
          durationDays: plan.durationDays,
          price: plan.price,
          experienceLevel: plan.experienceLevel,
          status: planStatusToApi(plan.status),
          notes: plan.notes,
        ),
      ),
    );
    return result.when(
      success: (response) => _planFrom(response.data),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<void>> deletePlan(String planId) async {
    final result = await safeApiCall(() => _services.deletePlan(planId));
    return result.when(
      success: (_) => const ApiResult.success(null),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<void>> addMeal(String planId, CoachPlanMeal meal) async {
    final result = await safeApiCall(
      () => _services.createMeal(
        planId,
        StorePlanMealRequestModel(
          dayNumber: meal.dayNumber,
          name: meal.name,
          mealType: mealTypeToApi(meal.mealType),
          calories: meal.calories,
          proteinG: meal.proteinG,
          carbsG: meal.carbsG,
          fatG: meal.fatG,
        ),
      ),
    );
    return result.when(
      success: (_) => const ApiResult.success(null),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<void>> addExercise(
    String planId,
    CoachPlanExercise exercise,
  ) async {
    final result = await safeApiCall(
      () => _services.createExercise(
        planId,
        StorePlanExerciseRequestModel(
          dayNumber: exercise.dayNumber,
          name: exercise.name,
          sets: exercise.sets,
          reps: exercise.reps,
          restSeconds: exercise.restSeconds,
          muscleGroup: muscleToApi(exercise.muscleGroup),
          equipment: equipmentToApi(exercise.equipment),
        ),
      ),
    );
    return result.when(
      success: (_) => const ApiResult.success(null),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<List<CoachPlanRequest>>> listRequests() async {
    final result = await safeApiCall(_services.listRequests);
    return result.when(
      success: (response) {
        final raw = response.data['requests'];
        if (raw is! List) return const ApiResult.success([]);
        final requests = raw
            .whereType<Map>()
            .map(
              (item) => PlanAssignmentModel.fromJson(
                Map<String, dynamic>.from(item),
              ).toRequest(),
            )
            .toList();
        return ApiResult.success(requests);
      },
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<PlanAssignmentModel>> acceptRequest({
    required String assignmentId,
    String? startedAt,
  }) async {
    final result = await safeApiCall(
      () => _services.acceptRequest(
        assignmentId,
        AcceptPlanAssignmentRequestModel(startedAt: startedAt),
      ),
    );
    return result.when(
      success: (response) {
        final json = response.data['assignment'] ?? response.data['request'];
        if (json is! Map) {
          return ApiResult.failure(
            ApiErrorModel(message: ApiErrorConstants.defaultError),
          );
        }
        return ApiResult.success(
          PlanAssignmentModel.fromJson(Map<String, dynamic>.from(json)),
        );
      },
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<void>> rejectRequest(String assignmentId) async {
    final result = await safeApiCall(
      () => _services.rejectRequest(assignmentId),
    );
    return result.when(
      success: (_) => const ApiResult.success(null),
      failure: ApiResult.failure,
    );
  }

  ApiResult<CoachPlan> _planFrom(Map<String, dynamic> data) {
    final json = data['plan'];
    if (json is! Map) {
      return ApiResult.failure(
        ApiErrorModel(message: ApiErrorConstants.defaultError),
      );
    }
    return ApiResult.success(
      TrainingPlanModel.fromJson(Map<String, dynamic>.from(json)).toCoachPlan(),
    );
  }

  List<CoachPlan> _parsePlans(dynamic raw) {
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map(
          (item) => TrainingPlanModel.fromJson(
            Map<String, dynamic>.from(item),
          ).toCoachPlan(),
        )
        .toList();
  }
}
