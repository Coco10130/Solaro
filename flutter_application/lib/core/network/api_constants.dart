class ApiConstants {
  static const String baseUrl = 'https://hqc8q8rd-8080.asse.devtunnels.ms/api/';

  // static const String mapboxUriSearch =
  //     'https://api.mapbox.com/search/searchbox/v1/suggest';
  // static const String mapboxUriRetrieve =
  //     'https://api.mapbox.com/search/searchbox/v1/retrieve';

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
  static const String lunarInfoEndpoint = 'astrology/v1/lunar-events';
  static const String elementalInsightEndpoint =
      'astrology/v1/elemental-balance';

  static const String cosmicInsightEndpoint =
      "cosmic-insight/v1/daily/personalized";
}
