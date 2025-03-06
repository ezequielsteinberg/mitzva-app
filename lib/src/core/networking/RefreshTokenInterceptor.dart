
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:template/config/networking/http_client.dart';

import 'HeaderInterceptor.dart';
import 'HttpError.dart';
import 'RefreshTokenRepository.dart';

class RefreshTokenInterceptor extends InterceptorsWrapper {
  final responseCodeRefreshToken = [401, 403];
  late final HttpClient _client;
  late final RefreshTokenRepository _refreshTokenRepository;

  RefreshTokenInterceptor(this._client, this._refreshTokenRepository);

  @override
  void onError(DioException error, ErrorInterceptorHandler handler) async {
    if (_requireRefreshToken(error.response?.statusCode)) {
      RequestOptions requestOptions = error.requestOptions;

      //TODO Change to response object refresh token
      final Either<HttpError, dynamic> result =
          await _refreshTokenRepository.refreshToken();

      result.fold(
        (errorService) {
          handler.reject(error);
        },
        (success) async {
          final options = _getOptions(
            serviceMethod: error.requestOptions.method,
            userToken: success.access,
          );

          final response = await _client.dio.request<Map<String, dynamic>>(
            requestOptions.path,
            options: options,
            data: requestOptions.data,
            queryParameters: requestOptions.queryParameters,
          );

          return handler.resolve(response);
        },
      );
    } else {
      handler.next(error);
    }
  }

  Options _getOptions({
    required String serviceMethod,
    required String userToken,
  }) {
    final options = Options(method: serviceMethod);
    options.headers = HeaderInterceptor.getHeaders(userToken);
    return options;
  }

  bool _requireRefreshToken(int? statusCode) =>
      responseCodeRefreshToken.contains(statusCode);
}

final refreshTokenInterceptor = Provider(
  (ref) => RefreshTokenInterceptor(
    ref.read(httpClientProvider),
    ref.watch(refreshTokenRepository),
  ),
);
