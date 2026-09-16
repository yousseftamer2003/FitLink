// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlanMealModel _$PlanMealModelFromJson(Map<String, dynamic> json) =>
    PlanMealModel(
      id: json['id'] as String,
      trainingPlanId: json['training_plan_id'] as String?,
      dayNumber: (json['day_number'] as num).toInt(),
      name: json['name'] as String,
      mealType: json['meal_type'] as String,
      calories: (json['calories'] as num?)?.toInt(),
      proteinG: jsonToDouble(json['protein_g']),
      carbsG: jsonToDouble(json['carbs_g']),
      fatG: jsonToDouble(json['fat_g']),
      description: json['description'] as String?,
      ingredients: json['ingredients'] as String?,
      servingSize: json['serving_size'] as String?,
      imageUrl: json['image_url'] as String?,
      displayOrder: (json['display_order'] as num?)?.toInt(),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$PlanMealModelToJson(PlanMealModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'training_plan_id': instance.trainingPlanId,
      'day_number': instance.dayNumber,
      'name': instance.name,
      'meal_type': instance.mealType,
      'calories': instance.calories,
      'protein_g': instance.proteinG,
      'carbs_g': instance.carbsG,
      'fat_g': instance.fatG,
      'description': instance.description,
      'ingredients': instance.ingredients,
      'serving_size': instance.servingSize,
      'image_url': instance.imageUrl,
      'display_order': instance.displayOrder,
      'notes': instance.notes,
    };

PlanExerciseModel _$PlanExerciseModelFromJson(Map<String, dynamic> json) =>
    PlanExerciseModel(
      id: json['id'] as String,
      trainingPlanId: json['training_plan_id'] as String?,
      dayNumber: (json['day_number'] as num).toInt(),
      name: json['name'] as String,
      sets: (json['sets'] as num?)?.toInt(),
      reps: (json['reps'] as num?)?.toInt(),
      restSeconds: (json['rest_seconds'] as num?)?.toInt(),
      videoUrl: json['video_url'] as String?,
      videoFileUrl: json['video_file_url'] as String?,
      description: json['description'] as String?,
      muscleGroup: json['muscle_group'] as String?,
      equipment: json['equipment'] as String?,
      durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
      displayOrder: (json['display_order'] as num?)?.toInt(),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$PlanExerciseModelToJson(PlanExerciseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'training_plan_id': instance.trainingPlanId,
      'day_number': instance.dayNumber,
      'name': instance.name,
      'sets': instance.sets,
      'reps': instance.reps,
      'rest_seconds': instance.restSeconds,
      'video_url': instance.videoUrl,
      'video_file_url': instance.videoFileUrl,
      'description': instance.description,
      'muscle_group': instance.muscleGroup,
      'equipment': instance.equipment,
      'duration_seconds': instance.durationSeconds,
      'display_order': instance.displayOrder,
      'notes': instance.notes,
    };

TrainingPlanModel _$TrainingPlanModelFromJson(Map<String, dynamic> json) =>
    TrainingPlanModel(
      id: json['id'] as String,
      coachId: json['coach_id'] as String?,
      title: json['title'] as String,
      description: json['description'] as String?,
      goal: json['goal'] as String?,
      durationDays: (json['duration_days'] as num?)?.toInt(),
      price: jsonToDouble(json['price']),
      experienceLevel: json['experience_level'] as String?,
      status: json['status'] as String?,
      notes: json['notes'] as String?,
      mealsCount: (json['meals_count'] as num?)?.toInt(),
      exercisesCount: (json['exercises_count'] as num?)?.toInt(),
      meals:
          (json['meals'] as List<dynamic>?)
              ?.map((e) => PlanMealModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      exercises:
          (json['exercises'] as List<dynamic>?)
              ?.map(
                (e) => PlanExerciseModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      requestStatus: json['request_status'] as String?,
    );

Map<String, dynamic> _$TrainingPlanModelToJson(TrainingPlanModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'coach_id': instance.coachId,
      'title': instance.title,
      'description': instance.description,
      'goal': instance.goal,
      'duration_days': instance.durationDays,
      'price': instance.price,
      'experience_level': instance.experienceLevel,
      'status': instance.status,
      'notes': instance.notes,
      'meals_count': instance.mealsCount,
      'exercises_count': instance.exercisesCount,
      'meals': instance.meals,
      'exercises': instance.exercises,
      'request_status': instance.requestStatus,
    };

PublicClientModel _$PublicClientModelFromJson(Map<String, dynamic> json) =>
    PublicClientModel(
      id: json['id'] as String,
      fullName: json['full_name'] as String,
      profilePhotoUrl: json['profile_photo_url'] as String?,
      goal: json['goal'] as String?,
      experienceLevel: json['experience_level'] as String?,
      heightCm: (json['height_cm'] as num?)?.toDouble(),
      weightKg: (json['weight_kg'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$PublicClientModelToJson(PublicClientModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'profile_photo_url': instance.profilePhotoUrl,
      'goal': instance.goal,
      'experience_level': instance.experienceLevel,
      'height_cm': instance.heightCm,
      'weight_kg': instance.weightKg,
    };

PlanAssignmentModel _$PlanAssignmentModelFromJson(Map<String, dynamic> json) =>
    PlanAssignmentModel(
      id: json['id'] as String,
      trainingPlanId: json['training_plan_id'] as String?,
      clientId: json['client_id'] as String?,
      startedAt: json['started_at'] as String?,
      status: json['status'] as String,
      currentDay: (json['current_day'] as num?)?.toInt() ?? 1,
      isCompleted: json['is_completed'] as bool? ?? false,
      plan: json['plan'] as Map<String, dynamic>?,
      client: json['client'] == null
          ? null
          : PublicClientModel.fromJson(json['client'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PlanAssignmentModelToJson(
  PlanAssignmentModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'training_plan_id': instance.trainingPlanId,
  'client_id': instance.clientId,
  'started_at': instance.startedAt,
  'status': instance.status,
  'current_day': instance.currentDay,
  'is_completed': instance.isCompleted,
  'plan': instance.plan,
  'client': instance.client,
};

Map<String, dynamic> _$StoreTrainingPlanRequestModelToJson(
  StoreTrainingPlanRequestModel instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'goal': instance.goal,
  'duration_days': instance.durationDays,
  'price': instance.price,
  'experience_level': instance.experienceLevel,
  'status': instance.status,
  'notes': instance.notes,
};

Map<String, dynamic> _$UpdateTrainingPlanRequestModelToJson(
  UpdateTrainingPlanRequestModel instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'goal': instance.goal,
  'duration_days': instance.durationDays,
  'price': instance.price,
  'experience_level': instance.experienceLevel,
  'status': instance.status,
  'notes': instance.notes,
};

Map<String, dynamic> _$StorePlanMealRequestModelToJson(
  StorePlanMealRequestModel instance,
) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'name': instance.name,
  'meal_type': instance.mealType,
  'calories': instance.calories,
  'protein_g': instance.proteinG,
  'carbs_g': instance.carbsG,
  'fat_g': instance.fatG,
};

Map<String, dynamic> _$StorePlanExerciseRequestModelToJson(
  StorePlanExerciseRequestModel instance,
) => <String, dynamic>{
  'day_number': instance.dayNumber,
  'name': instance.name,
  'sets': instance.sets,
  'reps': instance.reps,
  'rest_seconds': instance.restSeconds,
  'muscle_group': instance.muscleGroup,
  'equipment': instance.equipment,
};

Map<String, dynamic> _$AssignTrainingPlanRequestModelToJson(
  AssignTrainingPlanRequestModel instance,
) => <String, dynamic>{
  'client_id': instance.clientId,
  'started_at': instance.startedAt,
};

Map<String, dynamic> _$AcceptPlanAssignmentRequestModelToJson(
  AcceptPlanAssignmentRequestModel instance,
) => <String, dynamic>{'started_at': instance.startedAt};
