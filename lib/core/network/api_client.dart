import 'package:dio/dio.dart';

import 'api_exception.dart';

// JSON -> Model বানানোর function
typedef JsonParser<T> = T Function(dynamic data);

// সব ধরনের network call এক জায়গায়
class ApiClient {
  final Dio _dio;

  ApiClient(this._dio);

  // GET: ডাটা আনা
  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    JsonParser<T>? parser,
  }) {
    return _safeCall(
      () => _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      ),
      parser,
    );
  }

  // POST: নতুন ডাটা তৈরি
  Future<T> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    JsonParser<T>? parser,
  }) {
    return _safeCall(
      () => _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      ),
      parser,
    );
  }

  // PUT: পুরো ডাটা বদলানো
  Future<T> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    JsonParser<T>? parser,
  }) {
    return _safeCall(
      () => _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      ),
      parser,
    );
  }

  // PATCH: ডাটার একটা অংশ বদলানো
  Future<T> patch<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    JsonParser<T>? parser,
  }) {
    return _safeCall(
      () => _dio.patch(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      ),
      parser,
    );
  }

  // DELETE: ডাটা মুছে ফেলা
  Future<T> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    JsonParser<T>? parser,
  }) {
    return _safeCall(
      () => _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      ),
      parser,
    );
  }

  // UPLOAD: ফাইল পাঠানো (multipart/form-data)
  Future<T> uploadFile<T>(
    String path, {
    required String filePath,
    String fieldName = 'file',
    Map<String, dynamic>? fields,
    ProgressCallback? onSendProgress,
    CancelToken? cancelToken,
    JsonParser<T>? parser,
  }) async {
    final formData = FormData.fromMap({
      ...?fields,
      fieldName: await MultipartFile.fromFile(
        filePath,
        filename: filePath.split('/').last,
      ),
    });

    return _safeCall(
      () => _dio.post(
        path,
        data: formData,
        onSendProgress: onSendProgress,
        cancelToken: cancelToken,
      ),
      parser,
    );
  }

  // DOWNLOAD: ফাইল ডাউনলোড করে savePath-এ রাখা
  Future<void> downloadFile(
    String url,
    String savePath, {
    ProgressCallback? onReceiveProgress,
    CancelToken? cancelToken,
  }) async {
    try {
      await _dio.download(
        url,
        savePath,
        onReceiveProgress: onReceiveProgress,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  // সব call এখান দিয়ে যায়: error ধরা + parse করা
  Future<T> _safeCall<T>(
    Future<Response<dynamic>> Function() request,
    JsonParser<T>? parser,
  ) async {
    try {
      final response = await request();
      if (parser != null) return parser(response.data);
      return response.data as T;
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
