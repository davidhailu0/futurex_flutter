import 'package:dio/dio.dart';
import 'secure_storage.dart';

Dio createDio(
  SecureStore store, {
  String baseUrl = 'http://localhost:3000/api',
}) {
  final dio = Dio(
    BaseOptions(baseUrl: baseUrl, connectTimeout: const Duration(seconds: 10)),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await store.getToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onError: (e, handler) async {
        final shouldRetry =
            e.type == DioExceptionType.connectionError ||
            e.type == DioExceptionType.receiveTimeout;
        if (shouldRetry) {
          await Future.delayed(const Duration(milliseconds: 600));
          try {
            final clone = await dio.request(
              e.requestOptions.path,
              options: Options(
                method: e.requestOptions.method,
                headers: e.requestOptions.headers,
              ),
              data: e.requestOptions.data,
              queryParameters: e.requestOptions.queryParameters,
            );
            return handler.resolve(clone);
          } catch (_) {}
        }
        handler.next(e);
      },
    ),
  );

  return dio;
}
