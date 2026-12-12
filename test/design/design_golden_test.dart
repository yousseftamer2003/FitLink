// Golden renders of the option-2 design, from the real widget tree.
//
// These are not mockups: each test pumps the actual screen inside the
// providers it needs, in Arabic (RTL), at 393x852, and captures the painted
// output. Run with `flutter test --update-goldens test/design` to refresh.
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:fitlink_user/core/localization/app_locale.dart';
import 'package:fitlink_user/core/theme/app_theme.dart';
import 'package:fitlink_user/features/auth/domain/entities/specialization_entity.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/auth/domain/repositories/auth_repository.dart';
import 'package:fitlink_user/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:fitlink_user/features/auth/presentation/ui/pages/register_screen.dart';
import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_cubit.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_state.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/pages/coach_clients_screen.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/pages/coach_home_screen.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/pages/coach_plans_screen.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/widgets/coach_bottom_nav_bar.dart';
import 'package:fitlink_user/features/home/domain/models/coach_model.dart';
import 'package:fitlink_user/features/home/presentation/cubit/coaches_cubit.dart';
import 'package:fitlink_user/features/home/presentation/cubit/home_cubit.dart';
import 'package:fitlink_user/features/home/presentation/pages/coaches_screen.dart';
import 'package:fitlink_user/features/home/presentation/pages/home_screen.dart';
import 'package:fitlink_user/features/home/presentation/widgets/home_bottom_nav_bar.dart';
import 'package:fitlink_user/features/marketplace/domain/repositories/marketplace_repository.dart';
import 'package:fitlink_user/features/notifications/domain/models/app_notification.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:fitlink_user/features/notifications/presentation/pages/notifications_screen.dart';
import 'package:fitlink_user/features/plans/domain/repositories/plans_repository.dart';
import 'package:fitlink_user/features/profile/domain/repositories/profile_repository.dart';
import 'package:fitlink_user/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:fitlink_user/features/profile/presentation/pages/complete_profile_screen.dart';
import 'package:fitlink_user/features/subscriptions/domain/entities/subscription_entity.dart';
import 'package:fitlink_user/features/subscriptions/domain/repositories/subscriptions_repository.dart';
import 'package:fitlink_user/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/notifications_fakes.dart';

// ---------------------------------------------------------------------------
// Fonts: the test environment has no system fonts, so the goldens load Cairo
// (the closest match to the Arabic UI font used on device).
// ---------------------------------------------------------------------------
Future<void> _loadFonts() async {
  Future<void> load(String family, List<String> files) async {
    final loader = FontLoader(family);
    for (final name in files) {
      final bytes = File('test/fonts/$name').readAsBytesSync();
      loader.addFont(
        Future.value(ByteData.view(Uint8List.fromList(bytes).buffer)),
      );
    }
    await loader.load();
  }

  // Arabic UI text, with Roboto behind it for Latin and digits.
  await load('NotoArabic', const [
    'NotoSansArabic-Regular.ttf',
    'NotoSansArabic-Medium.ttf',
    'NotoSansArabic-Bold.ttf',
  ]);
  await load('Roboto', const ['Roboto-Regular.ttf', 'Roboto-Bold.ttf']);
  await load('MaterialIcons', const ['MaterialIcons-Regular.otf']);
}

// ---------------------------------------------------------------------------
// Repository stubs: the screens only read their cubit's state, never a repo.
// ---------------------------------------------------------------------------
class _NoMarketplaceRepo implements MarketplaceRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

class _NoPlansRepo implements CoachPlansRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

class _NoProfileRepo implements ProfileRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

class _NoSubscriptionsRepo implements SubscriptionsRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

class _NoAuthRepo implements AuthRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

class _HomeCubitStub extends HomeCubit {
  _HomeCubitStub() : super(marketplaceRepository: _NoMarketplaceRepo());
  void seed(HomeState state) => emit(state);
}

class _CoachesCubitStub extends CoachesCubit {
  _CoachesCubitStub() : super(marketplaceRepository: _NoMarketplaceRepo());
  void seed(CoachesState state) => emit(state);
}

class _CoachWorkspaceCubitStub extends CoachWorkspaceCubit {
  _CoachWorkspaceCubitStub()
    : super(
        coachPlansRepository: _NoPlansRepo(),
        profileRepository: _NoProfileRepo(),
        subscriptionsRepository: _NoSubscriptionsRepo(),
      );
  void seed(CoachWorkspaceState state) => emit(state);
}

// ---------------------------------------------------------------------------
// Fixtures: real Arabic content, the same shape the API returns.
// ---------------------------------------------------------------------------
const _coaches = [
  CoachModel(
    id: '1',
    name: 'أحمد سيد',
    specialty: 'Strength Training',
    rating: 4.9,
    reviewCount: 128,
    pricePerHour: 150,
    isVerified: true,
    isTopRated: true,
    headline: 'برنامج 12 أسبوع لبناء العضل من غير إصابات',
    serviceType: 'Online & In-Person',
  ),
  CoachModel(
    id: '2',
    name: 'منة الله حسن',
    specialty: 'Nutrition',
    rating: 4.7,
    reviewCount: 86,
    pricePerHour: 120,
    isVerified: true,
    headline: 'تغذية عملية للأكل المصري، من غير حرمان',
    serviceType: 'In-Person',
  ),
  CoachModel(
    id: '3',
    name: 'كريم عبد الله',
    specialty: 'Boxing',
    rating: 4.8,
    reviewCount: 54,
    pricePerHour: 180,
    isVerified: false,
    isTopRated: true,
    headline: 'تأسيس ملاكمة من الصفر مع لياقة',
    serviceType: 'Online & In-Person',
  ),
];

const _specializations = [
  SpecializationEntity(id: 1, name: 'Strength Training', nameAr: 'تدريب القوة'),
  SpecializationEntity(id: 2, name: 'Nutrition', nameAr: 'تغذية'),
  SpecializationEntity(id: 3, name: 'Boxing', nameAr: 'ملاكمة'),
  SpecializationEntity(id: 4, name: 'Yoga', nameAr: 'يوجا'),
];

CoachWorkspaceState _coachState() {
  const profile = CoachWorkspaceProfile(
    id: 'c1',
    name: 'يوسف طارق',
    phone: '+201000000000',
    email: 'youssef@fitlink.app',
    bio: 'مدرب قوة وتغذية',
    yearsOfExperience: 6,
    hourlyPrice: 150,
    monthlyPrice: 1800,
    availableOnline: true,
    availableInPerson: true,
    availabilityDays: 'السبت - الخميس',
    specializations: ['Strength Training'],
    skills: ['Powerlifting'],
    certificates: [],
    transformations: [],
  );

  const plan = CoachPlan(
    id: 'p1',
    title: 'خطة بناء العضل - 8 أسابيع',
    goal: 'زيادة الكتلة العضلية',
    durationDays: 56,
    price: 1800,
    status: CoachPlanStatus.active,
    meals: [
      CoachPlanMeal(
        id: 'm1',
        dayNumber: 1,
        name: 'فطار',
        mealType: CoachMealType.breakfast,
      ),
    ],
    exercises: [
      CoachPlanExercise(
        id: 'e1',
        dayNumber: 1,
        name: 'سكوات',
        sets: 4,
        reps: 10,
        restSeconds: 90,
        muscleGroup: CoachMuscleGroup.legs,
        equipment: CoachExerciseEquipment.bar,
      ),
    ],
  );

  const plan2 = CoachPlan(
    id: 'p2',
    title: 'تنشيف 6 أسابيع',
    goal: 'خسارة دهون مع الحفاظ على العضل',
    durationDays: 42,
    price: 1400,
    status: CoachPlanStatus.draft,
  );

  const plan3 = CoachPlan(
    id: 'p3',
    title: 'تأسيس للمبتدئين',
    goal: 'تعلم الحركات الأساسية',
    durationDays: 30,
    price: 900,
    status: CoachPlanStatus.archived,
  );

  const request = CoachPlanRequest(
    id: 'r1',
    planId: 'p1',
    planTitle: 'خطة بناء العضل - 8 أسابيع',
    planPrice: 1800,
    clientId: 'u1',
    clientName: 'سارة محمود',
    clientGoal: 'بناء عضل',
    status: CoachAssignmentStatus.pending,
    requestedAtLabel: 'من يومين',
    clientNote: 'محتاجة الخطة تبدأ الأسبوع الجاي',
  );

  return const CoachWorkspaceState(
    profile: profile,
    plans: [plan, plan2, plan3],
    requests: [request],
    subscriptions: [
      SubscriptionEntity(
        id: 's1',
        type: SubscriptionType.monthly,
        status: SubscriptionStatus.pending,
        coachId: 'c1',
        clientId: 'u1',
        clientName: 'سارة محمود',
        planTitle: 'خطة بناء العضل - 8 أسابيع',
      ),
      SubscriptionEntity(
        id: 's2',
        type: SubscriptionType.plan,
        status: SubscriptionStatus.pending,
        coachId: 'c1',
        clientId: 'u2',
        clientName: 'محمد علي',
        planTitle: 'تنشيف 6 أسابيع',
      ),
    ],
    clients: [
      CoachClient(
        id: 'u3',
        name: 'سارة محمود',
        planTitle: 'خطة بناء العضل - 8 أسابيع',
        goal: 'بناء عضل',
        currentDay: 18,
        durationDays: 56,
        status: CoachAssignmentStatus.active,
      ),
      CoachClient(
        id: 'u4',
        name: 'محمد علي',
        planTitle: 'تنشيف 6 أسابيع',
        goal: 'خسارة دهون',
        currentDay: 9,
        durationDays: 42,
        status: CoachAssignmentStatus.active,
      ),
      CoachClient(
        id: 'u5',
        name: 'نورهان عادل',
        planTitle: 'تأسيس للمبتدئين',
        goal: 'لياقة عامة',
        currentDay: 27,
        durationDays: 30,
        status: CoachAssignmentStatus.active,
      ),
    ],
  );
}

// ---------------------------------------------------------------------------
// Harness
// ---------------------------------------------------------------------------
final _boundaryKey = GlobalKey();

ThemeData _theme() {
  final base = AppTheme.light;
  return base.copyWith(
    textTheme: base.textTheme.apply(
      fontFamily: 'NotoArabic',
      fontFamilyFallback: const ['Roboto'],
    ),
    primaryTextTheme: base.primaryTextTheme.apply(
      fontFamily: 'NotoArabic',
      fontFamilyFallback: const ['Roboto'],
    ),
  );
}

Widget _app({
  required List<BlocProvider> providers,
  required Widget home,
}) {
  return ScreenUtilInit(
    designSize: const Size(393, 852),
    builder: (context, child) => MultiBlocProvider(
      providers: providers,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: _theme(),
        locale: const Locale('ar'),
        supportedLocales: AppLocale.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: home,
      ),
    ),
  );
}

Future<void> _pump(WidgetTester tester, Widget app) async {
  // Real shadows instead of the solid-black rectangles flutter_test paints.
  // Reset inside _capture, because the framework verifies painting debug
  // variables are unset before a test finishes.
  debugDisableShadows = false;
  tester.view.physicalSize = const Size(786, 1704);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(RepaintBoundary(key: _boundaryKey, child: app));
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pumpAndSettle();
}

/// Renders the painted widget tree and writes it to disk: a 2x copy in
/// /downloads for review and a committed 1x reference next to the test.
///
/// The golden comparator is not used because it stalls in this environment;
/// these are still real renders of the built tree, not mockups.
Future<void> _capture(WidgetTester tester, String name) async {
  final boundary =
      _boundaryKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 2);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    expect(data, isNotNull);
    final bytes = data!.buffer.asUint8List();

    final dir = Directory('/downloads');
    if (dir.existsSync()) {
      File('/downloads/design-$name.png').writeAsBytesSync(bytes);
    }
    final referenceDir = Directory('test/design/goldens');
    if (!referenceDir.existsSync()) {
      referenceDir.createSync(recursive: true);
    }
    File('test/design/goldens/$name.png').writeAsBytesSync(bytes);
    image.dispose();
  });
  debugDisableShadows = true;
}

void main() {
  setUpAll(() async {
    await _loadFonts();
  });

  testWidgets('member home', (tester) async {
    final auth = AuthCubit(authRepository: _NoAuthRepo())
      ..specializations = _specializations;
    final home = _HomeCubitStub()
      ..seed(
        const HomeState.success(
          userName: 'مروان',
          activeCoachesCount: 24,
          activePlansCount: 6,
          coaches: _coaches,
        ),
      );
    final notifications = NotificationsCubit(
      notificationsRepository: FakeNotificationsRepository(
        items: [
          notification(id: 'n1', title: 'رسالة من الكابتن أحمد'),
          notification(id: 'n2', title: 'وقت تمرين النهاردة'),
        ],
        unreadCount: 2,
      ),
    );

    await _pump(
      tester,
      _app(
        providers: [
          BlocProvider<AuthCubit>.value(value: auth),
          BlocProvider<HomeCubit>.value(value: home),
          BlocProvider<NotificationsCubit>.value(value: notifications),
        ],
        home: const HomeScreen(),
      ),
    );
    await _capture(tester, 'home');
  });

  testWidgets('member home with the bottom nav', (tester) async {
    final auth = AuthCubit(authRepository: _NoAuthRepo())
      ..specializations = _specializations;
    final home = _HomeCubitStub()
      ..seed(
        const HomeState.success(
          userName: 'مروان',
          activeCoachesCount: 24,
          activePlansCount: 6,
          coaches: _coaches,
        ),
      );
    final notifications = NotificationsCubit(
      notificationsRepository: FakeNotificationsRepository(unreadCount: 2),
    );

    await _pump(
      tester,
      _app(
        providers: [
          BlocProvider<AuthCubit>.value(value: auth),
          BlocProvider<HomeCubit>.value(value: home),
          BlocProvider<NotificationsCubit>.value(value: notifications),
        ],
        home: Scaffold(
          backgroundColor: Colors.transparent,
          body: const HomeScreen(),
          bottomNavigationBar: HomeBottomNavBar(
            currentTab: HomeTab.home,
            onTabSelected: (_) {},
          ),
        ),
      ),
    );
    await _capture(tester, 'home-shell');
  });

  testWidgets('coaches list', (tester) async {
    final auth = AuthCubit(authRepository: _NoAuthRepo())
      ..specializations = _specializations;
    final coaches = _CoachesCubitStub()
      ..seed(const CoachesState(coaches: _coaches));

    await _pump(
      tester,
      _app(
        providers: [
          BlocProvider<AuthCubit>.value(value: auth),
          BlocProvider<CoachesCubit>.value(value: coaches),
        ],
        home: const CoachesScreen(),
      ),
    );
    await _capture(tester, 'coaches');
  });

  testWidgets('notifications', (tester) async {
    final repository = FakeNotificationsRepository(
      items: [
        notification(
          id: 'n1',
          title: 'رسالة من الكابتن أحمد سيد',
          body: 'خطتك الأسبوع الجاي جاهزة.',
        ),
        notification(
          id: 'n2',
          title: 'فيت لينك',
          body: 'وقت تمرين النهاردة 💪',
          type: NotificationType.reminder,
        ),
        notification(
          id: 'n3',
          title: 'إعلان جديد',
          body: 'الكابتن يقدر يضيف وجبات لخطتك.',
          type: NotificationType.announcement,
          isRead: true,
        ),
        notification(
          id: 'n4',
          title: 'رسالة من الكابتن منة',
          body: 'الوجبات اتعدلت.',
          age: const Duration(days: 2),
          isRead: true,
        ),
      ],
      unreadCount: 2,
    );
    final notifications = NotificationsCubit(
      notificationsRepository: repository,
    )..load();

    await _pump(
      tester,
      _app(
        providers: [BlocProvider<NotificationsCubit>.value(value: notifications)],
        home: const NotificationsScreen(),
      ),
    );
    await _capture(tester, 'notifications');
  });

  testWidgets('coach home', (tester) async {
    final workspace = _CoachWorkspaceCubitStub()..seed(_coachState());
    final notifications = NotificationsCubit(
      notificationsRepository: FakeNotificationsRepository(unreadCount: 2),
    );

    await _pump(
      tester,
      _app(
        providers: [
          BlocProvider<CoachWorkspaceCubit>.value(value: workspace),
          BlocProvider<NotificationsCubit>.value(value: notifications),
        ],
        home: const CoachHomeScreen(),
      ),
    );
    await _capture(tester, 'coach-home');
  });

  testWidgets('coach home with the bottom nav', (tester) async {
    final workspace = _CoachWorkspaceCubitStub()..seed(_coachState());
    final notifications = NotificationsCubit(
      notificationsRepository: FakeNotificationsRepository(unreadCount: 2),
    );

    await _pump(
      tester,
      _app(
        providers: [
          BlocProvider<CoachWorkspaceCubit>.value(value: workspace),
          BlocProvider<NotificationsCubit>.value(value: notifications),
        ],
        home: Scaffold(
          backgroundColor: Colors.transparent,
          body: const CoachHomeScreen(),
          bottomNavigationBar: CoachBottomNavBar(
            currentTab: CoachTab.home,
            requestBadge: 2,
            onTabSelected: (_) {},
          ),
        ),
      ),
    );
    await _capture(tester, 'coach-home-shell');
  });

  testWidgets('coach clients', (tester) async {
    final workspace = _CoachWorkspaceCubitStub()..seed(_coachState());

    await _pump(
      tester,
      _app(
        providers: [BlocProvider<CoachWorkspaceCubit>.value(value: workspace)],
        home: const CoachClientsScreen(),
      ),
    );
    await _capture(tester, 'coach-clients');
  });

  testWidgets('coach plans', (tester) async {
    final workspace = _CoachWorkspaceCubitStub()..seed(_coachState());

    await _pump(
      tester,
      _app(
        providers: [BlocProvider<CoachWorkspaceCubit>.value(value: workspace)],
        home: const CoachPlansScreen(),
      ),
    );
    await _capture(tester, 'coach-plans');
  });

  testWidgets('member sign-up with Continue with Google', (tester) async {
    final auth = AuthCubit(authRepository: _NoAuthRepo());

    await _pump(
      tester,
      _app(
        providers: [BlocProvider<AuthCubit>.value(value: auth)],
        home: const RegisterScreen(),
      ),
    );
    await _capture(tester, 'register');
  });

  testWidgets('profile completion after Google sign-in', (tester) async {
    final auth = AuthCubit(authRepository: _NoAuthRepo());
    final profile = ProfileCubit(profileRepository: _NoProfileRepo());
    // What the API returns for a brand new Google account.
    final googleUser = UserEntity(
      id: 'u9',
      name: 'جابر رمضان',
      phone: '',
      role: UserRole.user,
      email: 'gaber@gmail.com',
    );

    await _pump(
      tester,
      _app(
        providers: [
          BlocProvider<AuthCubit>.value(value: auth),
          BlocProvider<ProfileCubit>.value(value: profile),
        ],
        home: CompleteProfileScreen(user: googleUser),
      ),
    );
    await _capture(tester, 'complete-profile');
  });
}
