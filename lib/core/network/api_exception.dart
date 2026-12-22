import 'package:dio/dio.dart';

// পুরো অ্যাপে একটাই error type
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  const ApiException(this.message, {this.statusCode});

  // DioException -> সহজ বার্তা
  factory ApiException.fromDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiException('Connection timed out. Please try again.');
      case DioExceptionType.sendTimeout:
        return const ApiException('Request took too long to send.');
      case DioExceptionType.receiveTimeout:
        return const ApiException('Server took too long to respond.');
      case DioExceptionType.badCertificate:
        return const ApiException('Invalid security certificate.');
      case DioExceptionType.badResponse:
        return ApiException._fromResponse(e.response);
      case DioExceptionType.cancel:
        return const ApiException('Request was cancelled.');
      case DioExceptionType.connectionError:
        return const ApiException('No internet connection.');
      case DioExceptionType.unknown:
        return ApiException(e.message ?? 'Something went wrong.');
      case DioExceptionType.transformTimeout:
        return const ApiException('Processing the response took too long.');
    }
  }

  // Status code অনুযায়ী বার্তা
  factory ApiException._fromResponse(Response<dynamic>? response) {
    final statusCode = response?.statusCode;
    final data = response?.data;

    // server নিজে message পাঠালে সেটাই দেখাও
    if (data is Map && data['message'] is String) {
      return ApiException(data['message'] as String, statusCode: statusCode);
    }

    final message = switch (statusCode) {
      400 => 'Bad request.',
      401 => 'Unauthorized. Please log in again.',
      403 => 'You do not have permission.',
      404 => 'Not found.',
      422 => 'Invalid data.',
      500 => 'Internal server error.',
      503 => 'Service unavailable.',
      _ => 'Server error ($statusCode).',
    };

    return ApiException(message, statusCode: statusCode);
  }

  @override
  String toString() => message;
}
