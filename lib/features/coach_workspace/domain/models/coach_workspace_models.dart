enum CoachPlanStatus { draft, active, archived }

enum CoachMealType {
  breakfast,
  lunch,
  dinner,
  snack,
  preWorkout,
  postWorkout,
}

enum CoachMuscleGroup {
  chest,
  back,
  legs,
  shoulders,
  arms,
  core,
  fullBody,
}

enum CoachExerciseEquipment { bodyweight, dumbbell, bar, machine, none }

enum CoachAssignmentStatus { pending, active, rejected, completed, cancelled }

enum CoachPlanFilter { all, draft, active, archived }

enum CoachRequestFilter { pending, all }

class CoachWorkspaceProfile {
  const CoachWorkspaceProfile({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.bio,
    required this.yearsOfExperience,
    required this.hourlyPrice,
    required this.monthlyPrice,
    required this.availableOnline,
    required this.availableInPerson,
    required this.availabilityDays,
    required this.specializations,
    required this.skills,
    required this.certificates,
    required this.transformations,
    this.pendingApproval = false,
  });

  final String id;
  final String name;
  final String phone;
  final String email;
  final String bio;
  final int yearsOfExperience;
  final double hourlyPrice;
  final double monthlyPrice;
  final bool availableOnline;
  final bool availableInPerson;
  final String availabilityDays;
  final List<String> specializations;
  final List<String> skills;
  final List<CoachCertificate> certificates;
  final List<String> transformations;
  final bool pendingApproval;

  CoachWorkspaceProfile copyWith({
    String? name,
    String? phone,
    String? email,
    String? bio,
    int? yearsOfExperience,
    double? hourlyPrice,
    double? monthlyPrice,
    bool? availableOnline,
    bool? availableInPerson,
    String? availabilityDays,
    List<String>? specializations,
    List<String>? skills,
  }) {
    return CoachWorkspaceProfile(
      id: id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      bio: bio ?? this.bio,
      yearsOfExperience: yearsOfExperience ?? this.yearsOfExperience,
      hourlyPrice: hourlyPrice ?? this.hourlyPrice,
      monthlyPrice: monthlyPrice ?? this.monthlyPrice,
      availableOnline: availableOnline ?? this.availableOnline,
      availableInPerson: availableInPerson ?? this.availableInPerson,
      availabilityDays: availabilityDays ?? this.availabilityDays,
      specializations: specializations ?? this.specializations,
      skills: skills ?? this.skills,
      certificates: certificates,
      transformations: transformations,
      pendingApproval: pendingApproval,
    );
  }
}

class CoachCertificate {
  const CoachCertificate({
    required this.title,
    required this.issuer,
  });

  final String title;
  final String issuer;
}

class CoachPlanMeal {
  const CoachPlanMeal({
    required this.id,
    required this.dayNumber,
    required this.name,
    required this.mealType,
    this.calories,
    this.proteinG,
    this.carbsG,
    this.fatG,
  });

  final String id;
  final int dayNumber;
  final String name;
  final CoachMealType mealType;
  final int? calories;
  final int? proteinG;
  final int? carbsG;
  final int? fatG;

  String get mealTypeLabel => switch (mealType) {
        CoachMealType.breakfast => 'Breakfast',
        CoachMealType.lunch => 'Lunch',
        CoachMealType.dinner => 'Dinner',
        CoachMealType.snack => 'Snack',
        CoachMealType.preWorkout => 'Pre-workout',
        CoachMealType.postWorkout => 'Post-workout',
      };
}

class CoachPlanExercise {
  const CoachPlanExercise({
    required this.id,
    required this.dayNumber,
    required this.name,
    required this.sets,
    required this.reps,
    required this.restSeconds,
    required this.muscleGroup,
    required this.equipment,
  });

  final String id;
  final int dayNumber;
  final String name;
  final int sets;
  final int reps;
  final int restSeconds;
  final CoachMuscleGroup muscleGroup;
  final CoachExerciseEquipment equipment;

  String get muscleLabel => switch (muscleGroup) {
        CoachMuscleGroup.chest => 'Chest',
        CoachMuscleGroup.back => 'Back',
        CoachMuscleGroup.legs => 'Legs',
        CoachMuscleGroup.shoulders => 'Shoulders',
        CoachMuscleGroup.arms => 'Arms',
        CoachMuscleGroup.core => 'Core',
        CoachMuscleGroup.fullBody => 'Full body',
      };

  String get equipmentLabel => switch (equipment) {
        CoachExerciseEquipment.bodyweight => 'Bodyweight',
        CoachExerciseEquipment.dumbbell => 'Dumbbell',
        CoachExerciseEquipment.bar => 'Bar',
        CoachExerciseEquipment.machine => 'Machine',
        CoachExerciseEquipment.none => 'None',
      };
}

class CoachPlan {
  const CoachPlan({
    required this.id,
    required this.title,
    required this.price,
    required this.status,
    this.description,
    this.goal,
    this.durationDays,
    this.experienceLevel,
    this.notes,
    this.meals = const [],
    this.exercises = const [],
  });

  final String id;
  final String title;
  final String? description;
  final String? goal;
  final int? durationDays;
  final double price;
  final String? experienceLevel;
  final CoachPlanStatus status;
  final String? notes;
  final List<CoachPlanMeal> meals;
  final List<CoachPlanExercise> exercises;

  String get statusLabel => switch (status) {
        CoachPlanStatus.draft => 'Draft',
        CoachPlanStatus.active => 'Active',
        CoachPlanStatus.archived => 'Archived',
      };

  CoachPlan copyWith({
    String? title,
    String? description,
    String? goal,
    int? durationDays,
    double? price,
    String? experienceLevel,
    CoachPlanStatus? status,
    String? notes,
    List<CoachPlanMeal>? meals,
    List<CoachPlanExercise>? exercises,
  }) {
    return CoachPlan(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      goal: goal ?? this.goal,
      durationDays: durationDays ?? this.durationDays,
      price: price ?? this.price,
      experienceLevel: experienceLevel ?? this.experienceLevel,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      meals: meals ?? this.meals,
      exercises: exercises ?? this.exercises,
    );
  }
}

class CoachPlanRequest {
  const CoachPlanRequest({
    required this.id,
    required this.planId,
    required this.planTitle,
    required this.planPrice,
    required this.clientId,
    required this.clientName,
    required this.clientGoal,
    required this.status,
    required this.requestedAtLabel,
    this.clientNote,
  });

  final String id;
  final String planId;
  final String planTitle;
  final double planPrice;
  final String clientId;
  final String clientName;
  final String clientGoal;
  final CoachAssignmentStatus status;
  final String requestedAtLabel;
  final String? clientNote;

  CoachPlanRequest copyWith({CoachAssignmentStatus? status}) {
    return CoachPlanRequest(
      id: id,
      planId: planId,
      planTitle: planTitle,
      planPrice: planPrice,
      clientId: clientId,
      clientName: clientName,
      clientGoal: clientGoal,
      status: status ?? this.status,
      requestedAtLabel: requestedAtLabel,
      clientNote: clientNote,
    );
  }
}

class CoachClient {
  const CoachClient({
    required this.id,
    required this.name,
    required this.planTitle,
    required this.goal,
    required this.currentDay,
    required this.durationDays,
    required this.status,
    this.startedAtLabel,
  });

  final String id;
  final String name;
  final String planTitle;
  final String goal;
  final int currentDay;
  final int durationDays;
  final CoachAssignmentStatus status;
  final String? startedAtLabel;

  double get progress {
    if (durationDays <= 0) return 0;
    return (currentDay / durationDays).clamp(0, 1);
  }
}

extension CoachPlanFilterX on CoachPlanFilter {
  String get label => switch (this) {
        CoachPlanFilter.all => 'All',
        CoachPlanFilter.draft => 'Draft',
        CoachPlanFilter.active => 'Active',
        CoachPlanFilter.archived => 'Archived',
      };
}

extension CoachRequestFilterX on CoachRequestFilter {
  String get label => switch (this) {
        CoachRequestFilter.pending => 'Pending',
        CoachRequestFilter.all => 'All',
      };
}
