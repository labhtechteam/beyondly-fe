import 'package:dio/dio.dart';
import '../../utils/token_manager.dart';
import 'url_list.dart';

class ApiClient {
  static final Dio dio = Dio(BaseOptions(
    baseUrl: UrlList.baseUrl,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 30),
  ))
    ..interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        final token = TokenManager.token.value;
        if (token != null) options.headers['Authorization'] = 'Bearer $token';
        handler.next(options);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) await TokenManager.clear();
        handler.next(error);
      },
    ));

  static String errorMessage(Object e) {
    final data = e is DioException ? e.response?.data : null;
    if (data is Map && data['error'] != null) return '${data['error']}';
    return 'Something went wrong. Please try again.';
  }
}
