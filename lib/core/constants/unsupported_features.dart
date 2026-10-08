/// Backend capabilities that are not in FitLink OpenAPI 1.0.0.
/// The Flutter app hides or degrades these until contracts exist.
class UnsupportedApiFeatures {
  UnsupportedApiFeatures._();

  static const payments =
      'No payment checkout, wallet, receipt, or refund endpoints. Subscriptions are request-only until the coach accepts.';
  static const messaging =
      'No conversation or message endpoints; chat CTAs stay hidden.';
  static const jobPosts =
      'No client job-post or coach-proposal endpoints.';
  static const notifications =
      'No notification list, unread count, or device-token APIs.';
  static const favoritesAndFilters =
      'Coach list only supports search + page. No favorites, specialty, price, or location filters.';
  static const locations =
      'Profiles accept country_id/city_id but no lookup endpoints exist.';
  static const coachMediaManagement =
      'Certificates and transformations can only be sent at coach registration.';
  static const accountRecovery =
      'No forgot-password, OTP, or reset endpoints.';
  static const coachClientsIndex =
      'No dedicated coach client-list endpoint; clients are derived from plan requests.';
}
