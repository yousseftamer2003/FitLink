import 'package:dio/dio.dart';
import 'package:fitlink_user/core/apis/base_api_response.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/features/plans/data/models/plan_models.dart';
import 'package:retrofit/retrofit.dart';

part 'plans_services.g.dart';

@RestApi()
abstract class UserPlansServices {
  factory UserPlansServices(Dio dio) = _UserPlansServices;

  @GET(ApiEndPoints.userPlans)
  Future<BaseApiResponseMap> listPlans();

  @GET(ApiEndPoints.userPlan)
  Future<BaseApiResponseMap> getPlan(@Path('plan') String planId);

  @POST(ApiEndPoints.userPlanRequest)
  Future<BaseApiResponseMap> requestPlan(@Path('plan') String planId);

  @GET(ApiEndPoints.userPlanRequests)
  Future<BaseApiResponseMap> listRequests();
}

@RestApi()
abstract class CoachPlansServices {
  factory CoachPlansServices(Dio dio) = _CoachPlansServices;

  @GET(ApiEndPoints.coachPlans)
  Future<BaseApiResponseMap> listPlans({@Query('page') int? page});

  @POST(ApiEndPoints.coachPlans)
  Future<BaseApiResponseMap> createPlan(
    @Body() StoreTrainingPlanRequestModel body,
  );

  @GET(ApiEndPoints.coachPlan)
  Future<BaseApiResponseMap> getPlan(@Path('plan') String planId);

  @PUT(ApiEndPoints.coachPlan)
  Future<BaseApiResponseMap> updatePlan(
    @Path('plan') String planId,
    @Body() UpdateTrainingPlanRequestModel body,
  );

  @DELETE(ApiEndPoints.coachPlan)
  Future<BaseApiResponseMap> deletePlan(@Path('plan') String planId);

  @POST(ApiEndPoints.coachPlanAssign)
  Future<BaseApiResponseMap> assignPlan(
    @Path('plan') String planId,
    @Body() AssignTrainingPlanRequestModel body,
  );

  @GET(ApiEndPoints.coachPlanRequests)
  Future<BaseApiResponseMap> listRequests();

  @POST(ApiEndPoints.coachPlanRequestAccept)
  Future<BaseApiResponseMap> acceptRequest(
    @Path('assignment') String assignmentId,
    @Body() AcceptPlanAssignmentRequestModel body,
  );

  @POST(ApiEndPoints.coachPlanRequestReject)
  Future<BaseApiResponseMap> rejectRequest(
    @Path('assignment') String assignmentId,
  );

  @POST(ApiEndPoints.coachPlanMeals)
  Future<BaseApiResponseMap> createMeal(
    @Path('plan') String planId,
    @Body() StorePlanMealRequestModel body,
  );

  @POST(ApiEndPoints.coachPlanExercises)
  Future<BaseApiResponseMap> createExercise(
    @Path('plan') String planId,
    @Body() StorePlanExerciseRequestModel body,
  );
}
