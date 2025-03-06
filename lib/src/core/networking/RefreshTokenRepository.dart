import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:template/config/networking/http_client.dart';
import 'package:template/domain/entities/photo.dart';
import 'package:template/domain/managers/preferences_manager.dart';
import 'package:template/infraestructure/managers/preferences_manager_impl.dart';

import 'HttpError.dart';


const _REFRESH_TOKEN_SERVICE = '_REFRESH_TOKEN_SERVICE';

class RefreshTokenRepository {
  late PreferencesManager _preferences;
  late HttpClient _client;

  RefreshTokenRepository(
      {required PreferencesManager preferencesManager, required HttpClient client}) {
    _preferences = preferencesManager;
    _client = client;
  }

  Future<Either<HttpError, dynamic>> refreshToken() async {
    try {
      final result = await _client.dio.post<List<dynamic>>(
          _REFRESH_TOKEN_SERVICE);
      return right(
        1
      );
    } on DioException catch (exception) {
      return left(
        HttpError.dioError(
          exception,
        ),
      );
    }
  }
}

final refreshTokenRepository = Provider((ref) =>
    RefreshTokenRepository(
      preferencesManager: ref.watch(preferenceManagerProvider),
      client: ref.read(httpClientProvider)
    ));
