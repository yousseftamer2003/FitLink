class AppConfig {
  AppConfig._();

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://fitlink.soft-ora.com/api',
  );

  /// Public Reverb key (`REVERB_APP_KEY`). Override with
  /// `--dart-define=REVERB_APP_KEY=...` when the server key changes.
  static const String reverbAppKey = String.fromEnvironment(
    'REVERB_APP_KEY',
    defaultValue: 'jkfhdfskt348itrddkfhgdfk348',
  );

  /// The Google Cloud Web client ID (`GOOGLE_CLIENT_ID` on the server). The
  /// Google ID token is issued for this audience and the backend checks it.
  /// Override with `--dart-define=GOOGLE_SERVER_CLIENT_ID=...`.
  static const String googleServerClientId = String.fromEnvironment(
    'GOOGLE_SERVER_CLIENT_ID',
    defaultValue:
        '877354099659-cnconmab0pb55n0fuvjs830ennliv292.apps.googleusercontent.com',
  );

  static String get origin {
    const suffix = '/api';
    if (baseUrl.endsWith(suffix)) {
      return baseUrl.substring(0, baseUrl.length - suffix.length);
    }
    return baseUrl;
  }
}
