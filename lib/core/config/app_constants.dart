class AppConstants {
  AppConstants._();

  static const String currency = 'AED';

  static const int maxBeneficiaries = 5;
  static const int minNicknameLength = 2;
  static const int maxNicknameLength = 20;
  static const int maxPhoneDigits = 12;
  static const int localPhoneDigits = 10;
  static const double topUpFee = 3;
  static const double unverifiedMonthlyLimit = 500;
  static const double verifiedMonthlyLimit = 1000;
  static const double totalMonthlyLimit = 3000;

  static const List<double> topUpOptions = [5, 10, 20, 30, 50, 75, 100];

  static const String cacheKey = 'raseed_cache_v2';
  static const String themeKey = 'raseed_theme_mode';
  static const String languageKey = 'raseed_language';
  static const String mockDbKey = 'raseed_mock_db_v2';
}
