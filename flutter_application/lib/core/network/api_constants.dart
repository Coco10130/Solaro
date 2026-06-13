class ApiConstants {
  // static const String baseUrl = 'https://3q3clsn7-8080.asse.devtunnels.ms/api/';
  // static const String baseUrl = 'https://generally-casual-killdeer.ngrok-free.app/api/';
  // static const String baseUrl =
  //     'https://dj2ksn6w-8080.asse.devtunnels.ms/api/'; // IOS
  // static const String baseUrl =
  //     'https://sd6wd54k-8080.asse.devtunnels.ms/api/'; // ANDROID

  static const String baseUrl =
      'https://astrology-dating-app-server.onrender.com/api/'; // PRODUCTION

  static const String googleAuthRegister = 'auth/v1/google/android/register';
  static const String googleAuthLogin = 'auth/v1/google/android/login';

  static const String appleRegister = 'auth/v1/apple/login';

  static const String register = 'auth/v1/register';
  static const String login = 'auth/client/login';
  static const String sendOtp = 'auth/v1/email/otp';
  static const String verifyOtp = 'auth/v1/verify-otp';

  static const String searchLocationEndpoint = 'location/v2/search';

  static const String createUserDetails = 'profile/v1/user/info';
  static const String getCurrentUser = 'profile/v1/user';

  // -------------------------- HOME -------------------------- //
  static const String getDailyHoroscope = 'horoscope/v1/generate/daily';
  static const String getDailyAffirmation = 'horoscope/v1/daily-affirmation';
  static const String getPersonalNumber = 'horoscope/v1/personal-number';
  static const String getTransit = 'astrology/v1/transits';

  // -------------------------- FORECAST -------------------------- //
  static const String getMainTheme =
      'horoscope/v1/personal-number/interpretation';
  static const String getMetrics = 'horoscope/v1/calculate/numerology';
  static const String getGrowthOpportunity = 'cosmic-insight/v1/daily';
  static const String getChallenge = 'cosmic-insight/v1/daily/challenges';
  static const String getCompatibilityInsights = 'compatibility/v1/insights';

  // -------------------------- PROFILE -------------------------- //
  static const String getElementalBalance = 'chart/v1/elemental-balance';
  static const String getHousePlacement = 'house/v1/placements';
  static const String getNatalChartResponse = 'chart/v1/natal';

  // -------------------------- REPORT -------------------------- //
  static const String getPlanetPositions = 'astrology/v1/planet-positions';
  static const String getAscendant = 'astrology/v1/ascendants';
  static const String getAspectPoints = 'astrology/v1/aspects-points';
  static const String getSavedMatches = 'compatibility/v1/get/saves';
  static const String getNatalChart = 'chart/v1/chart-planets';
  static String getNatalPlanetsDetails(String planet) =>
      'astrology/v1/natal-planet/$planet';

  // -------------------------- MATCH -------------------------- //
  static const String postMatch = 'compatibility/v1/manual-check';
  static const String getMatchesHistory = 'compatibility/v1/get/history';
  static String saveMatch(String id) => 'compatibility/v1/save/$id';

  // -------------------------- ASK THE STARS -------------------------- //
  static const String sendMessage = 'void/v1/ask';
  static const String getHistory = 'void/v1/history';

  // -------------------------- PAYMENT -------------------------- //
  static const String checkoutSession = 'subscriptions/v1/checkout-session';

  // -------------------------- PAYMENT -------------------------- //
  static const String getNotifications = 'notification/v1/user';
  static const String markAllAsRead = 'notification/v1/mark-read';
  static const String getUnreadCount = 'notification/v1/unread-count';
  static String markAsRead(String id) => 'notification/v1/mark-read/$id';
}
