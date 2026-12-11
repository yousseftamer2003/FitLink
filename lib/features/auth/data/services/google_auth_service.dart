import 'package:google_sign_in/google_sign_in.dart';

/// Raised when Google sign-in cannot hand back an ID token.
class GoogleSignInFailure implements Exception {
  const GoogleSignInFailure(this.message, {this.canceled = false});

  /// The message used when the member closed the Google sheet themselves.
  static const String canceledMessage = 'Sign-in canceled.';

  /// A message the app can show as-is.
  final String message;

  /// True when the member closed the Google sheet themselves, which is not an
  /// error worth showing.
  final bool canceled;

  @override
  String toString() => message;
}

/// Runs the native Google sign-in flow and returns the OpenID Connect ID token
/// for the backend to verify.
///
/// The backend is the only place that decides who the member is: it checks the
/// token's signature, audience, issuer and expiry itself, so nothing here is
/// trusted beyond the token.
class GoogleAuthService {
  GoogleAuthService({String? serverClientId})
    : _serverClientId = serverClientId;

  /// The Web client ID of the Google Cloud project. The ID token is issued for
  /// this audience, which is what the backend checks.
  final String? _serverClientId;

  bool _initialized = false;

  Future<String> idToken() async {
    final signIn = GoogleSignIn.instance;

    if (!_initialized) {
      try {
        await signIn.initialize(serverClientId: _serverClientId);
        _initialized = true;
      } on GoogleSignInException catch (error) {
        throw GoogleSignInFailure(
          'Google sign-in is not set up on this build (${error.code.name}).',
        );
      }
    }

    final GoogleSignInAccount account;

    try {
      account = await signIn.authenticate(scopeHint: const ['email', 'profile']);
    } on GoogleSignInException catch (error) {
      if (error.code == GoogleSignInExceptionCode.canceled) {
        throw const GoogleSignInFailure(
          GoogleSignInFailure.canceledMessage,
          canceled: true,
        );
      }

      throw GoogleSignInFailure(
        'Google sign-in failed (${error.code.name}). Please try again.',
      );
    }

    final token = account.authentication.idToken;

    if (token == null || token.isEmpty) {
      throw const GoogleSignInFailure(
        'Google did not return a sign-in token. Please try again.',
      );
    }

    return token;
  }
}
