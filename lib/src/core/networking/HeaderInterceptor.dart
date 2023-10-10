import 'dart:io';

import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../managers/PreferencesManager.dart';

class HeaderInterceptor extends InterceptorsWrapper {
  late PreferencesManager _preferences;

  HeaderInterceptor(PreferencesManager preferencesManager) {
    this._preferences = preferencesManager;
  }

  static const String _AUTH_HEADER = "Authorization";
  static const String _CONTENT_TYPE = "ContentType";
  static const String _PLATFORM = "platform";
  static const String _BEARER = "Bearer ";

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers = getHeaders(_preferences.getUserToken());
    handler.next(options);
  }

  static Map<String, dynamic> getHeaders(String userToken) {
    return {
      _AUTH_HEADER: _BEARER + userToken,
      _CONTENT_TYPE: "application/json",
      _PLATFORM: Platform.isIOS ? "iOS" : "android"
    };
  }
}

final headerInterceptorProvider = Provider(
  (ref) => HeaderInterceptor(
    ref.watch(preferenceManagerProvider),
  ),
);
