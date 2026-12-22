import 'package:dio/dio.dart';

// প্রতিটা request-এ token যোগ করে, 401 এলে জানায়
class AuthInterceptor extends Interceptor {
  final String? Function() getToken;
  final void Function()? onUnauthorized;

  AuthInterceptor({required this.getToken, this.onUnauthorized});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = getToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options); // request সামনে পাঠাও
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      onUnauthorized?.call(); // যেমন: token মুছে login page-এ পাঠানো
    }
    handler.next(err); // error সামনে পাঠাও
  }
}
