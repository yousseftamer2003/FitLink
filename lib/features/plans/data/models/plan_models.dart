import 'package:fitlink_user/core/apis/json_converters.dart';
import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';
import 'package:json_annotation/json_annotation.dart';

part 'plan_models.g.dart';

@JsonSerializable()
class PlanMealModel {
  final String id;
  @JsonKey(name: 'training_plan_id')
  final String? trainingPlanId;
  @JsonKey(name: 'day_number')
  final int dayNumber;
  final String name;
  @JsonKey(name: 'meal_type')
  final String mealType;
  final int? calories;
  @JsonKey(name: 'protein_g', fromJson: jsonToDouble)
  final double? proteinG;
  @JsonKey(name: 'carbs_g', fromJson: jsonToDouble)
  final double? carbsG;
  @JsonKey(name: 'fat_g', fromJson: jsonToDouble)
  final double? fatG;
  final String? description;
  final String? ingredients;
  @JsonKey(name: 'serving_size')
  final String? servingSize;
  @JsonKey(name: 'image_url')
  final String? imageUrl;
  @JsonKey(name: 'display_order')
  final int? displayOrder;
  final String? notes;

  PlanMealModel({
    required this.id,
    this.trainingPlanId,
    required this.dayNumber,
    required this.name,
    required this.mealType,
    this.calories,
    this.proteinG,
    this.carbsG,
    this.fatG,
    this.description,
    this.ingredients,
    this.servingSize,
    this.imageUrl,
    this.displayOrder,
    this.notes,
  });

  factory PlanMealModel.fromJson(Map<String, dynamic> json) =>
      _$PlanMealModelFromJson(json);

  CoachPlanMeal toEntity() => CoachPlanMeal(
        id: id,
        dayNumber: dayNumber,
        name: name,
        mealType: _mealTypeFromApi(mealType),
        calories: calories,
        proteinG: proteinG?.round(),
        carbsG: carbsG?.round(),
        fatG: fatG?.round(),
      );
}

@JsonSerializable()
class PlanExerciseModel {
  final String id;
  @JsonKey(name: 'training_plan_id')
  final String? trainingPlanId;
  @JsonKey(name: 'day_number')
  final int dayNumber;
  final String name;
  final int? sets;
  final int? reps;
  @JsonKey(name: 'rest_seconds')
  final int? restSeconds;
  @JsonKey(name: 'video_url')
  final String? videoUrl;
  @JsonKey(name: 'video_file_url')
  final String? videoFileUrl;
  final String? description;
  @JsonKey(name: 'muscle_group')
  final String? muscleGroup;
  final String? equipment;
  @JsonKey(name: 'duration_seconds')
  final int? durationSeconds;
  @JsonKey(name: 'display_order')
  final int? displayOrder;
  final String? notes;

  PlanExerciseModel({
    required this.id,
    this.trainingPlanId,
    required this.dayNumber,
    required this.name,
    this.sets,
    this.reps,
    this.restSeconds,
    this.videoUrl,
    this.videoFileUrl,
    this.description,
    this.muscleGroup,
    this.equipment,
    this.durationSeconds,
    this.displayOrder,
    this.notes,
  });

  factory PlanExerciseModel.fromJson(Map<String, dynamic> json) =>
      _$PlanExerciseModelFromJson(json);

  CoachPlanExercise toEntity() => CoachPlanExercise(
        id: id,
        dayNumber: dayNumber,
        name: name,
        sets: sets ?? 0,
        reps: reps ?? 0,
        restSeconds: restSeconds ?? 0,
        muscleGroup: _muscleFromApi(muscleGroup),
        equipment: _equipmentFromApi(equipment),
      );
}

@JsonSerializable()
class TrainingPlanModel {
  final String id;
  @JsonKey(name: 'coach_id')
  final String? coachId;
  final String title;
  final String? description;
  final String? goal;
  @JsonKey(name: 'duration_days')
  final int? durationDays;
  @JsonKey(fromJson: jsonToDouble)
  final double? price;
  @JsonKey(name: 'experience_level')
  final String? experienceLevel;
  final String? status;
  final String? notes;
  @JsonKey(name: 'meals_count')
  final int? mealsCount;
  @JsonKey(name: 'exercises_count')
  final int? exercisesCount;
  final List<PlanMealModel> meals;
  final List<PlanExerciseModel> exercises;
  @JsonKey(name: 'request_status')
  final String? requestStatus;

  TrainingPlanModel({
    required this.id,
    this.coachId,
    required this.title,
    this.description,
    this.goal,
    this.durationDays,
    this.price,
    this.experienceLevel,
    this.status,
    this.notes,
    this.mealsCount,
    this.exercisesCount,
    this.meals = const [],
    this.exercises = const [],
    this.requestStatus,
  });

  factory TrainingPlanModel.fromJson(Map<String, dynamic> json) =>
      _$TrainingPlanModelFromJson(json);

  CoachPlan toCoachPlan() => CoachPlan(
        id: id,
        title: title,
        description: description,
        goal: goal,
        durationDays: durationDays,
        price: price ?? 0,
        experienceLevel: experienceLevel,
        status: _planStatusFromApi(status),
        notes: notes,
        meals: meals.map((m) => m.toEntity()).toList(),
        exercises: exercises.map((e) => e.toEntity()).toList(),
      );
}

@JsonSerializable()
class PublicClientModel {
  final String id;
  @JsonKey(name: 'full_name')
  final String fullName;
  @JsonKey(name: 'profile_photo_url')
  final String? profilePhotoUrl;
  final String? goal;
  @JsonKey(name: 'experience_level')
  final String? experienceLevel;
  @JsonKey(name: 'height_cm')
  final double? heightCm;
  @JsonKey(name: 'weight_kg')
  final double? weightKg;

  PublicClientModel({
    required this.id,
    required this.fullName,
    this.profilePhotoUrl,
    this.goal,
    this.experienceLevel,
    this.heightCm,
    this.weightKg,
  });

  factory PublicClientModel.fromJson(Map<String, dynamic> json) =>
      _$PublicClientModelFromJson(json);
}

@JsonSerializable()
class PlanAssignmentModel {
  final String id;
  @JsonKey(name: 'training_plan_id')
  final String? trainingPlanId;
  @JsonKey(name: 'client_id')
  final String? clientId;
  @JsonKey(name: 'started_at')
  final String? startedAt;
  final String status;
  @JsonKey(name: 'current_day')
  final int currentDay;
  @JsonKey(name: 'is_completed')
  final bool isCompleted;
  final Map<String, dynamic>? plan;
  final PublicClientModel? client;

  PlanAssignmentModel({
    required this.id,
    this.trainingPlanId,
    this.clientId,
    this.startedAt,
    required this.status,
    this.currentDay = 1,
    this.isCompleted = false,
    this.plan,
    this.client,
  });

  factory PlanAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$PlanAssignmentModelFromJson(json);

  TrainingPlanModel? get parsedPlan {
    if (plan == null) return null;
    return TrainingPlanModel.fromJson(plan!);
  }

  CoachPlanRequest toRequest() {
    final parsed = parsedPlan;
    return CoachPlanRequest(
      id: id,
      planId: trainingPlanId ?? parsed?.id ?? '',
      planTitle: parsed?.title ?? 'Training plan',
      planPrice: parsed?.price ?? 0,
      clientId: clientId ?? client?.id ?? '',
      clientName: client?.fullName ?? 'Client',
      clientGoal: client?.goal ?? '',
      status: _assignmentStatusFromApi(status),
      requestedAtLabel: startedAt ?? '',
    );
  }

  CoachClient toClient() {
    final parsed = parsedPlan;
    return CoachClient(
      id: clientId ?? client?.id ?? id,
      name: client?.fullName ?? 'Client',
      planTitle: parsed?.title ?? 'Training plan',
      goal: client?.goal ?? parsed?.goal ?? '',
      currentDay: currentDay,
      durationDays: parsed?.durationDays ?? 0,
      status: _assignmentStatusFromApi(status),
      startedAtLabel: startedAt,
    );
  }
}

class HomeTodayModel {
  @JsonKey(name: 'day_number')
  final int dayNumber;
  @JsonKey(name: 'is_completed')
  final bool isCompleted;
  final TrainingPlanModel? plan;
  final List<PlanMealModel> meals;
  final List<PlanExerciseModel> exercises;

  HomeTodayModel({
    required this.dayNumber,
    this.isCompleted = false,
    this.plan,
    this.meals = const [],
    this.exercises = const [],
  });

  factory HomeTodayModel.fromJson(Map<String, dynamic> json) {
    final planJson = json['plan'];
    return HomeTodayModel(
      dayNumber: jsonToIntRequired(json['day_number']),
      isCompleted: json['is_completed'] == true,
      plan: planJson is Map
          ? TrainingPlanModel.fromJson(Map<String, dynamic>.from(planJson))
          : null,
      meals: (json['meals'] as List<dynamic>? ?? [])
          .whereType<Map>()
          .map((e) => PlanMealModel.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      exercises: (json['exercises'] as List<dynamic>? ?? [])
          .whereType<Map>()
          .map((e) => PlanExerciseModel.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }
}

@JsonSerializable(createFactory: false)
class StoreTrainingPlanRequestModel {
  final String title;
  final String? description;
  final String? goal;
  @JsonKey(name: 'duration_days')
  final int? durationDays;
  final double price;
  @JsonKey(name: 'experience_level')
  final String? experienceLevel;
  final String? status;
  final String? notes;

  StoreTrainingPlanRequestModel({
    required this.title,
    required this.price,
    this.description,
    this.goal,
    this.durationDays,
    this.experienceLevel,
    this.status,
    this.notes,
  });

  Map<String, dynamic> toJson() => _$StoreTrainingPlanRequestModelToJson(this);
}

@JsonSerializable(createFactory: false)
class UpdateTrainingPlanRequestModel {
  final String? title;
  final String? description;
  final String? goal;
  @JsonKey(name: 'duration_days')
  final int? durationDays;
  final double? price;
  @JsonKey(name: 'experience_level')
  final String? experienceLevel;
  final String? status;
  final String? notes;

  UpdateTrainingPlanRequestModel({
    this.title,
    this.description,
    this.goal,
    this.durationDays,
    this.price,
    this.experienceLevel,
    this.status,
    this.notes,
  });

  Map<String, dynamic> toJson() =>
      _$UpdateTrainingPlanRequestModelToJson(this);
}

@JsonSerializable(createFactory: false)
class StorePlanMealRequestModel {
  @JsonKey(name: 'day_number')
  final int dayNumber;
  final String name;
  @JsonKey(name: 'meal_type')
  final String mealType;
  final int? calories;
  @JsonKey(name: 'protein_g')
  final num? proteinG;
  @JsonKey(name: 'carbs_g')
  final num? carbsG;
  @JsonKey(name: 'fat_g')
  final num? fatG;

  StorePlanMealRequestModel({
    required this.dayNumber,
    required this.name,
    required this.mealType,
    this.calories,
    this.proteinG,
    this.carbsG,
    this.fatG,
  });

  Map<String, dynamic> toJson() => _$StorePlanMealRequestModelToJson(this);
}

@JsonSerializable(createFactory: false)
class StorePlanExerciseRequestModel {
  @JsonKey(name: 'day_number')
  final int dayNumber;
  final String name;
  final int? sets;
  final int? reps;
  @JsonKey(name: 'rest_seconds')
  final int? restSeconds;
  @JsonKey(name: 'muscle_group')
  final String? muscleGroup;
  final String? equipment;

  StorePlanExerciseRequestModel({
    required this.dayNumber,
    required this.name,
    this.sets,
    this.reps,
    this.restSeconds,
    this.muscleGroup,
    this.equipment,
  });

  Map<String, dynamic> toJson() => _$StorePlanExerciseRequestModelToJson(this);
}

@JsonSerializable(createFactory: false)
class AssignTrainingPlanRequestModel {
  @JsonKey(name: 'client_id')
  final String clientId;
  @JsonKey(name: 'started_at')
  final String? startedAt;

  AssignTrainingPlanRequestModel({required this.clientId, this.startedAt});

  Map<String, dynamic> toJson() => _$AssignTrainingPlanRequestModelToJson(this);
}

@JsonSerializable(createFactory: false)
class AcceptPlanAssignmentRequestModel {
  @JsonKey(name: 'started_at')
  final String? startedAt;

  AcceptPlanAssignmentRequestModel({this.startedAt});

  Map<String, dynamic> toJson() =>
      _$AcceptPlanAssignmentRequestModelToJson(this);
}

CoachMealType _mealTypeFromApi(String value) {
  return switch (value) {
    'lunch' => CoachMealType.lunch,
    'dinner' => CoachMealType.dinner,
    'snack' => CoachMealType.snack,
    'pre_workout' => CoachMealType.preWorkout,
    'post_workout' => CoachMealType.postWorkout,
    _ => CoachMealType.breakfast,
  };
}

String mealTypeToApi(CoachMealType value) {
  return switch (value) {
    CoachMealType.breakfast => 'breakfast',
    CoachMealType.lunch => 'lunch',
    CoachMealType.dinner => 'dinner',
    CoachMealType.snack => 'snack',
    CoachMealType.preWorkout => 'pre_workout',
    CoachMealType.postWorkout => 'post_workout',
  };
}

CoachMuscleGroup _muscleFromApi(String? value) {
  return switch (value) {
    'back' => CoachMuscleGroup.back,
    'legs' => CoachMuscleGroup.legs,
    'shoulders' => CoachMuscleGroup.shoulders,
    'arms' => CoachMuscleGroup.arms,
    'core' => CoachMuscleGroup.core,
    'full_body' => CoachMuscleGroup.fullBody,
    _ => CoachMuscleGroup.chest,
  };
}

String muscleToApi(CoachMuscleGroup value) {
  return switch (value) {
    CoachMuscleGroup.chest => 'chest',
    CoachMuscleGroup.back => 'back',
    CoachMuscleGroup.legs => 'legs',
    CoachMuscleGroup.shoulders => 'shoulders',
    CoachMuscleGroup.arms => 'arms',
    CoachMuscleGroup.core => 'core',
    CoachMuscleGroup.fullBody => 'full_body',
  };
}

CoachExerciseEquipment _equipmentFromApi(String? value) {
  return switch (value) {
    'dumbbell' => CoachExerciseEquipment.dumbbell,
    'bar' => CoachExerciseEquipment.bar,
    'machine' => CoachExerciseEquipment.machine,
    'none' => CoachExerciseEquipment.none,
    _ => CoachExerciseEquipment.bodyweight,
  };
}

String equipmentToApi(CoachExerciseEquipment value) {
  return switch (value) {
    CoachExerciseEquipment.bodyweight => 'bodyweight',
    CoachExerciseEquipment.dumbbell => 'dumbbell',
    CoachExerciseEquipment.bar => 'bar',
    CoachExerciseEquipment.machine => 'machine',
    CoachExerciseEquipment.none => 'none',
  };
}

CoachPlanStatus _planStatusFromApi(String? value) {
  return switch (value) {
    'active' => CoachPlanStatus.active,
    'archived' => CoachPlanStatus.archived,
    _ => CoachPlanStatus.draft,
  };
}

String planStatusToApi(CoachPlanStatus value) {
  return switch (value) {
    CoachPlanStatus.draft => 'draft',
    CoachPlanStatus.active => 'active',
    CoachPlanStatus.archived => 'archived',
  };
}

CoachAssignmentStatus _assignmentStatusFromApi(String value) {
  return switch (value) {
    'active' => CoachAssignmentStatus.active,
    'rejected' => CoachAssignmentStatus.rejected,
    'completed' => CoachAssignmentStatus.completed,
    'cancelled' => CoachAssignmentStatus.cancelled,
    _ => CoachAssignmentStatus.pending,
  };
}
