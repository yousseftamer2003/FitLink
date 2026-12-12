// The Google sign-in path, end to end at the widget level: where the button
// lives, and where a member lands once Google hands the token back.
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/localization/app_locale.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_theme.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/auth/domain/repositories/auth_repository.dart';
import 'package:fitlink_user/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:fitlink_user/features/auth/presentation/ui/pages/login_screen.dart';
import 'package:fitlink_user/features/auth/presentation/ui/pages/register_screen.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_shared_widgets.dart';
import 'package:fitlink_user/features/profile/domain/repositories/profile_repository.dart';
import 'package:fitlink_user/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:fitlink_user/features/profile/presentation/pages/complete_profile_screen.dart';
import 'package:fitlink_user/l10n/generated/app_localizations.dart';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

class _NoAuthRepo implements AuthRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

class _AuthCubitStub extends AuthCubit {
  _AuthCubitStub() : super(authRepository: _NoAuthRepo());

  void seed(AuthState state) => emit(state);
}

class _FakeProfileRepo implements ProfileRepository {
  _FakeProfileRepo(this.result);

  final UserEntity result;
  UpdateUserProfileInput? lastInput;
  int updateCalls = 0;

  @override
  Future<ApiResult<UserEntity>> getUserProfile() async =>
      ApiResult.success(result);

  @override
  Future<ApiResult<UserEntity>> updateUserProfile(
    UpdateUserProfileInput input,
  ) async {
    lastInput = input;
    updateCalls++;
    return ApiResult.success(result);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

/// The test environment has no system fonts, so Ahem would draw every Arabic
/// glyph as a square and overflow the buttons. Load Cairo-like Noto Arabic the
/// same way the design renders do.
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

  await load('NotoArabic', const [
    'NotoSansArabic-Regular.ttf',
    'NotoSansArabic-Medium.ttf',
    'NotoSansArabic-Bold.ttf',
  ]);
  await load('Roboto', const ['Roboto-Regular.ttf', 'Roboto-Bold.ttf']);
  await load('MaterialIcons', const ['MaterialIcons-Regular.otf']);
}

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

/// What the API returns for an account created by Google: name and email from
/// the Google profile, nothing else. [complete] models the returning member.
UserEntity _googleUser({bool complete = false, UserRole role = UserRole.user}) {
  return UserEntity(
    id: 'u9',
    name: 'Gaber Ramadan',
    phone: complete ? '01001190182' : '',
    role: role,
    email: 'gaber@gmail.com',
    gender: complete ? 'male' : null,
    birthDate: complete ? '2000-01-01' : null,
    height: complete ? 180 : null,
    weight: complete ? 80 : null,
    goal: complete ? 'Stay Fit' : null,
    experienceLevel: complete ? 'beginner' : null,
  );
}

class _StubScreen extends StatelessWidget {
  const _StubScreen(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Scaffold(body: Text(label));
}

/// A member who already picked a gender, a birth date, a goal and a level but
/// still has no phone or body metrics - the state the completion screen has to
/// handle for a half-filled account.
UserEntity _halfFilledUser() {
  final google = _googleUser();
  return UserEntity(
    id: google.id,
    name: google.name,
    phone: '',
    role: google.role,
    email: google.email,
    gender: 'male',
    birthDate: '2000-01-01',
    goal: 'Stay Fit',
    experienceLevel: 'beginner',
  );
}

Widget _app({
  required AuthCubit auth,
  ProfileCubit? profile,
  required Widget home,
}) {
  return ScreenUtilInit(
    designSize: const Size(393, 852),
    builder: (context, child) => MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>.value(value: auth),
        if (profile != null) BlocProvider<ProfileCubit>.value(value: profile),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: _theme(),
        locale: const Locale('ar'),
        supportedLocales: AppLocale.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: home,
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case Routes.home:
              return MaterialPageRoute(
                builder: (_) => const _StubScreen('HOME'),
              );
            case Routes.coachHome:
              return MaterialPageRoute(
                builder: (_) => const _StubScreen('COACH_HOME'),
              );
            case Routes.completeProfile:
              return MaterialPageRoute(
                builder: (_) => const _StubScreen('COMPLETE_PROFILE'),
              );
            case Routes.login:
              return MaterialPageRoute(
                builder: (_) => const _StubScreen('LOGIN'),
              );
            default:
              return MaterialPageRoute(
                builder: (_) => const _StubScreen('UNKNOWN'),
              );
          }
        },
      ),
    ),
  );
}

Future<void> _pump(WidgetTester tester, Widget app) async {
  tester.view.physicalSize = const Size(786, 1704);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(app);
  await tester.pumpAndSettle();
}

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    await _loadFonts();
    l10n = await AppLocalizations.delegate.load(const Locale('ar'));
  });

  testWidgets('the sign-up screen shows Continue with Google above the form', (
    tester,
  ) async {
    final auth = _AuthCubitStub();

    await _pump(tester, _app(auth: auth, home: const RegisterScreen()));

    expect(find.text(l10n.authContinueWithGoogle), findsOneWidget);

    final googleY = tester.getTopLeft(find.byType(SocialLoginButton)).dy;
    final nameFieldY = tester.getTopLeft(find.text(l10n.authFullName)).dy;
    expect(
      googleY,
      lessThan(nameFieldY),
      reason: 'the button has to be reachable without scrolling past the form',
    );
  });

  testWidgets('the login screen keeps its Continue with Google button', (
    tester,
  ) async {
    final auth = _AuthCubitStub();

    await _pump(tester, _app(auth: auth, home: const LoginScreen()));

    expect(find.text(l10n.authContinueWithGoogle), findsOneWidget);
  });

  testWidgets('a new Google account is sent to profile completion', (
    tester,
  ) async {
    final auth = _AuthCubitStub();

    await _pump(tester, _app(auth: auth, home: const LoginScreen()));

    auth.seed(AuthState.loginSuccess(_googleUser()));
    await tester.pumpAndSettle();

    expect(find.text('COMPLETE_PROFILE'), findsOneWidget);
    expect(find.text('HOME'), findsNothing);
  });

  testWidgets('a returning Google account with a full profile goes home', (
    tester,
  ) async {
    final auth = _AuthCubitStub();

    await _pump(tester, _app(auth: auth, home: const LoginScreen()));

    auth.seed(AuthState.loginSuccess(_googleUser(complete: true)));
    await tester.pumpAndSettle();

    expect(find.text('HOME'), findsOneWidget);
    expect(find.text('COMPLETE_PROFILE'), findsNothing);
  });

  testWidgets('a coach keeps the coach shell', (tester) async {
    final auth = _AuthCubitStub();

    await _pump(tester, _app(auth: auth, home: const LoginScreen()));

    auth.seed(AuthState.loginSuccess(_googleUser(role: UserRole.coach)));
    await tester.pumpAndSettle();

    expect(find.text('COACH_HOME'), findsOneWidget);
    expect(find.text('COMPLETE_PROFILE'), findsNothing);
  });

  testWidgets('the sign-up screen routes a Google account the same way', (
    tester,
  ) async {
    final auth = _AuthCubitStub();

    await _pump(tester, _app(auth: auth, home: const RegisterScreen()));

    auth.seed(AuthState.loginSuccess(_googleUser()));
    await tester.pumpAndSettle();

    expect(find.text('COMPLETE_PROFILE'), findsOneWidget);
  });

  testWidgets('completing the profile saves it and opens the app', (
    tester,
  ) async {
    final auth = _AuthCubitStub();
    final repo = _FakeProfileRepo(_googleUser(complete: true));
    final profile = ProfileCubit(profileRepository: repo);
    final partial = _halfFilledUser();

    await _pump(
      tester,
      _app(
        auth: auth,
        profile: profile,
        home: CompleteProfileScreen(user: partial),
      ),
    );

    // Phone, height and weight are the only empty text fields; the rest of the
    // profile came back from the account.
    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), '01001190182');
    await tester.enterText(fields.at(1), '180');
    await tester.enterText(fields.at(2), '80');

    await tester.tap(find.text(l10n.profileCompleteSave));
    await tester.pumpAndSettle();

    expect(repo.updateCalls, 1);
    expect(repo.lastInput?.phone, '01001190182');
    expect(repo.lastInput?.height, 180);
    expect(repo.lastInput?.weight, 80);
    expect(repo.lastInput?.gender, 'male');
    expect(repo.lastInput?.goal, 'Stay Fit');
    expect(repo.lastInput?.experienceLevel, 'beginner');
    expect(repo.lastInput?.birthDate, '2000-01-01');
    expect(find.text('HOME'), findsOneWidget);
  });
}
