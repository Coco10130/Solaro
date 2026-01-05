class ApiConstants {
  static const String baseUrl = 'https://3q3clsn7-8080.asse.devtunnels.ms/api/';

  static const String googleAuthLogin = 'auth/v1/google/android/login';

  static const String googleAuthRegister = 'auth/v1/google/android/register';

  static const String createAccount = 'profile/v1/user/info';
  static const String getProfile = 'profile/v1/user';

  static const String searchLocationEndpoint = 'location/v1/search';

  static const String dailyGuidanceEndpoint = 'astrology/v1/daily-guidance';

  static const String cosmicTipsEndpoint = 'astrology/v1/cosmic-tips';

  static const String natalSummaryEndpoint = 'astrology/v1/natal-summary';

  static const String planetaryEndpoint = 'astrology/v1/planetary-hours';

  static String fetchPlanetaryHoursInfo(String planet) =>
      'v1/enhanced-planetary-data/$planet';

  static const String dailyStatus = 'astrology/v1/lunar-events';

  static const String elementalInsightEndpoint =
      'astrology/v1/elemental-balance';

  static const String cosmicInsightEndpoint =
      "astrology/v1/cosmic-insight/personalized";

  static const String checkCompatibility = 'compatibility/v1/manual-check';

  static const String saveCompatibilityMatch = 'compatibility/v1/save';

  static const String getSaveCompatibility = 'compatibility/v1/get/saves';
}
