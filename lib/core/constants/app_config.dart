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

  static String get origin {
    const suffix = '/api';
    if (baseUrl.endsWith(suffix)) {
      return baseUrl.substring(0, baseUrl.length - suffix.length);
    }
    return baseUrl;
  }
}
