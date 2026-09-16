import 'package:fitlink_user/core/apis/api_error_model.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/core/networking/safe_api_call.dart';
import 'package:fitlink_user/features/plans/data/models/plan_models.dart';
import 'package:fitlink_user/features/plans/data/services/plans_services.dart';
import 'package:fitlink_user/features/plans/domain/repositories/plans_repository.dart';

class UserPlansRepoImpl implements UserPlansRepository {
  UserPlansRepoImpl({required UserPlansServices userPlansServices})
      : _services = userPlansServices;

  final UserPlansServices _services;

  @override
  Future<ApiResult<List<PlanAssignmentModel>>> listAssignedPlans() async {
    final result = await safeApiCall(_services.listPlans);
    return result.when(
      success: (response) =>
          ApiResult.success(_parseAssignments(response.data['plans'])),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<PlanAssignmentModel>> getAssignedPlan(String planId) async {
    final result = await safeApiCall(() => _services.getPlan(planId));
    return result.when(
      success: (response) => _assignmentFrom(response.data, 'plan'),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<List<PlanAssignmentModel>>> listPlanRequests() async {
    final result = await safeApiCall(_services.listRequests);
    return result.when(
      success: (response) =>
          ApiResult.success(_parseAssignments(response.data['requests'])),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<PlanAssignmentModel>> requestPlan(String planId) async {
    final result = await safeApiCall(() => _services.requestPlan(planId));
    return result.when(
      success: (response) => _assignmentFrom(response.data, 'request'),
      failure: ApiResult.failure,
    );
  }

  ApiResult<PlanAssignmentModel> _assignmentFrom(
    Map<String, dynamic> data,
    String key,
  ) {
    final json = data[key] ?? data['assignment'] ?? data['plan'];
    if (json is! Map) {
      return ApiResult.failure(
        ApiErrorModel(message: ApiErrorConstants.defaultError),
      );
    }
    return ApiResult.success(
      PlanAssignmentModel.fromJson(Map<String, dynamic>.from(json)),
    );
  }

  List<PlanAssignmentModel> _parseAssignments(dynamic raw) {
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map(
          (item) =>
              PlanAssignmentModel.fromJson(Map<String, dynamic>.from(item)),
        )
        .toList();
  }
}
