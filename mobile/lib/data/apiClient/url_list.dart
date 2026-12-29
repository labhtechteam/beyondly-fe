class UrlList {
  /// Override: flutter run --dart-define=API_HOST=https://staging-api.beyondly.io
  static const host = String.fromEnvironment('API_HOST', defaultValue: 'https://api.beyondly.io');
  static const baseUrl = '$host/api';

  static const otpGenerate = '/user/otp/generate/';
  static const otpVerify = '/user/otp/verify/';
  static const marketSearch = '/marketdata/search/';
  static const marketQuote = '/marketdata/quote/';
}
