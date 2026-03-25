import 'package:dio/dio.dart';
import 'package:simple_store_app1/core/network/token_storage.dart';


class AuthInterceptor extends Interceptor {
  final Dio dio;

  bool _isRefreshing = false;
  List<RequestOptions> _queue = [];

  AuthInterceptor(this.dio);

  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler) async {

    // skip auth for refresh request
    if (options.extra["skipAuth"] == true) {
      return handler.next(options);
    }

    final token = await TokenStorage.getAccessToken();

    if (token != null) {
      options.headers["Authorization"] = "Bearer $token";
    }

    handler.next(options);
  }

  @override
  void onError(
      DioException err,
      ErrorInterceptorHandler handler) async {

    if (err.response?.statusCode == 401 &&
        err.requestOptions.extra["retried"] != true) {

      final refreshToken = await TokenStorage.getRefreshToken();

      if (refreshToken == null) {
        return handler.next(err);
      }

      // 👇 لو في refresh شغال
      if (_isRefreshing) {
        _queue.add(err.requestOptions);
        return;
      }

      _isRefreshing = true;

      try {
        final response = await dio.post(
          "/auth/refresh",
          data: {"refreshToken": refreshToken},
          options: Options(extra: {"skipAuth": true}),
        );

        final newAccessToken = response.data["accessToken"];
        final newRefreshToken = response.data["refreshToken"];

        await TokenStorage.saveTokens(
          accessToken: newAccessToken,
          refreshToken: newRefreshToken,
        );

        // 👇 اعادة تنفيذ الريكويست القديم
        final requestOptions = err.requestOptions;

        requestOptions.headers["Authorization"] =
        "Bearer $newAccessToken";

        requestOptions.extra["retried"] = true;

        final responseRetry = await dio.fetch(requestOptions);

        // 👇 تنفيذ كل الطلبات اللي كانت مستنية
        for (var req in _queue) {
          req.headers["Authorization"] = "Bearer $newAccessToken";
          dio.fetch(req);
        }

        _queue.clear();

        return handler.resolve(responseRetry);

      } catch (e) {
        await TokenStorage.clearTokens();
        return handler.next(err);
      } finally {
        _isRefreshing = false;
      }
    }

    handler.next(err);
  }
}