import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:template/src/core/managers/EnvironmentManager.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;

import 'HeaderInterceptor.dart';

class Client {
  Ref ref;
  final int _CONNECT_TIMEOUT = 30;
  final int _RECEIVE_TIMEOUT = 30;
  late Dio dio;

  Client({
    required this.ref,
    required HeaderInterceptor headerInterceptor,
  }) {
    final options = BaseOptions(
      baseUrl: ref.read(environmentManager).getApiUrl(),
      connectTimeout: Duration(seconds: _CONNECT_TIMEOUT),
      receiveTimeout: Duration(seconds: _RECEIVE_TIMEOUT),
    );
    dio = Dio(options);
    dio.interceptors.add(headerInterceptor);
    if (!kReleaseMode) {
      dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
        ),
      );
    }
  }
}

final httpClientProvider = Provider(
  (ref) => Client(
    ref: ref,
    headerInterceptor: ref.watch(headerInterceptorProvider),
  ),
);
