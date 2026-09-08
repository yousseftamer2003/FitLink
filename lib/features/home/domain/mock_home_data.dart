import 'package:fitlink_user/features/home/domain/models/coach_model.dart';
import 'package:fitlink_user/features/home/domain/models/fitness_category.dart';
import 'package:flutter/material.dart';

class MockHomeData {
  MockHomeData._();

  static const userName = 'Ahmed';

  static const recentSearches = [
    'CrossFit Coach',
    'Nutritionist',
    'Boxing Trainer',
  ];

  static const popularGoals = [
    'Build Muscle',
    'Lose Weight',
    'Stay Fit',
    'Endurance',
    'Calisthenics',
    'Boxing',
  ];

  static const categories = [
    FitnessCategory(
      id: 'online',
      name: 'Online Coaching',
      icon: Icons.videocam_rounded,
      coachCount: 86,
      gradientColors: [Color(0xFF006E2F), Color(0xFF4AE176)],
    ),
    FitnessCategory(
      id: 'calisthenics',
      name: 'Calisthenics',
      icon: Icons.accessibility_new_rounded,
      coachCount: 42,
      gradientColors: [Color(0xFF555F6F), Color(0xFF9CA3AF)],
    ),
    FitnessCategory(
      id: 'fitness',
      name: 'Fitness',
      icon: Icons.fitness_center_rounded,
      coachCount: 124,
      gradientColors: [Color(0xFF004B1E), Color(0xFF22C55E)],
    ),
    FitnessCategory(
      id: 'boxing',
      name: 'Boxing',
      icon: Icons.sports_mma_rounded,
      coachCount: 38,
      gradientColors: [Color(0xFF9D4300), Color(0xFFFF8E4D)],
    ),
  ];

  static const coaches = [
    CoachModel(
      id: '1',
      name: 'Sarah Johnson',
      specialty: 'Muscle Gain & HIIT',
      rating: 4.9,
      reviewCount: 120,
      pricePerHour: 45,
      isVerified: true,
      isTopRated: true,
      isFeatured: true,
      serviceType: 'Online & In-Person',
      headline: 'Lean muscle in 12 weeks — without living in the gym.',
      bio:
          'Certified strength coach with 8+ years helping clients build lean muscle and sustainable habits.',
    ),
    CoachModel(
      id: '2',
      name: 'Omar Farooq',
      specialty: 'Yoga & Mindfulness',
      rating: 5.0,
      reviewCount: 89,
      pricePerHour: 60,
      isVerified: true,
      isFeatured: true,
      serviceType: 'Online Only',
      headline: 'Calm strength. Daily mobility. Zero burnout.',
      bio:
          'Holistic wellness coach blending mobility work with mindfulness for balanced recovery.',
    ),
    CoachModel(
      id: '3',
      name: 'Mark Davies',
      specialty: 'CrossFit & Powerlifting',
      rating: 4.8,
      reviewCount: 156,
      pricePerHour: 55,
      isVerified: true,
      isTopRated: true,
      isFeatured: true,
      serviceType: 'In-Person',
      headline: 'PRs that stick. Programming built for real life, not just WODs.',
      bio:
          'Competitive athlete turned coach focused on functional strength and performance.',
    ),
    CoachModel(
      id: '4',
      name: 'Coach Youssef',
      specialty: 'Strength & Conditioning',
      rating: 4.9,
      reviewCount: 120,
      pricePerHour: 50,
      isVerified: true,
      isTopRated: true,
      serviceType: 'Online Only',
      headline: 'Busy professional? I’ll rebuild your strength around your calendar.',
      bio:
          'Elite performance coach specializing in strength training for busy professionals.',
    ),
    CoachModel(
      id: '5',
      name: 'Coach Amira',
      specialty: 'Calisthenics Expert',
      rating: 4.8,
      reviewCount: 94,
      pricePerHour: 40,
      isVerified: true,
      isTopRated: true,
      serviceType: 'Online & In-Person',
      headline: 'Your first muscle-up — coached safely, skill by skill.',
      bio:
          'Bodyweight mastery coach helping clients unlock advanced calisthenics skills safely.',
    ),
    CoachModel(
      id: '6',
      name: 'Coach Khaled',
      specialty: 'Boxing & Combat Fitness',
      rating: 4.7,
      reviewCount: 78,
      pricePerHour: 48,
      isVerified: true,
      serviceType: 'In-Person',
      headline: 'Sharp technique, hard rounds — boxing that actually makes you fitter.',
      bio:
          'Former amateur boxer offering technique-focused training and high-intensity conditioning.',
    ),
    CoachModel(
      id: '7',
      name: 'Sarah Ahmed',
      specialty: 'Elite CrossFit Specialist',
      rating: 4.9,
      reviewCount: 112,
      pricePerHour: 52,
      isVerified: true,
      isTopRated: true,
      serviceType: 'Online Only',
      headline: 'Engine + barbell. I coach the engine you keep after the Open.',
      bio:
          'CrossFit Level 2 trainer focused on sustainable high-performance and lifestyle transformation.',
    ),
    CoachModel(
      id: '8',
      name: 'Omar Kareem',
      specialty: 'Nutrition & Weight Loss',
      rating: 4.8,
      reviewCount: 67,
      pricePerHour: 44,
      isVerified: true,
      serviceType: 'Online Only',
      headline: 'Eat like an adult. Drop fat without dropping your social life.',
      bio:
          'Nutrition coach helping clients lose weight with habits they can keep on busy weeks.',
    ),
    CoachModel(
      id: '9',
      name: 'Layla Hassan',
      specialty: 'Yoga & Mobility Expert',
      rating: 5.0,
      reviewCount: 143,
      pricePerHour: 58,
      isVerified: true,
      isTopRated: true,
      serviceType: 'Online & In-Person',
      headline: 'Move pain-free again — mobility that unlocks your training.',
      bio:
          'Yoga and mobility specialist helping lifters and desk workers restore range and recover faster.',
    ),
  ];

  static List<CoachModel> get featuredCoaches =>
      coaches.where((c) => c.isFeatured).toList();

  static List<CoachModel> get topRatedCoaches =>
      coaches.where((c) => c.isTopRated).toList();

  static List<CoachModel> get trendingCoaches => coaches.take(3).toList();

  static List<CoachModel> searchCoaches(String query, {List<String> filters = const []}) {
    var results = coaches;
    if (query.trim().isNotEmpty) {
      final q = query.toLowerCase();
      results = results
          .where(
            (c) =>
                c.name.toLowerCase().contains(q) ||
                c.specialty.toLowerCase().contains(q) ||
                (c.headline?.toLowerCase().contains(q) ?? false) ||
                (c.bio?.toLowerCase().contains(q) ?? false),
          )
          .toList();
    }
    if (filters.isNotEmpty) {
      results = results
          .where(
            (c) => filters.any(
              (f) => c.specialty.toLowerCase().contains(f.toLowerCase()),
            ),
          )
          .toList();
    }
    if (results.isEmpty && query.trim().isEmpty && filters.isEmpty) {
      return coaches;
    }
    return results;
  }
}
