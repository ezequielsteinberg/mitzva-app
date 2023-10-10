import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../models/Photo.dart';
import '../managers/PreferencesManager.dart';
import 'Client.dart';
import 'HttpError.dart';


const _REFRESH_TOKEN_SERVICE = "_REFRESH_TOKEN_SERVICE";

class RefreshTokenRepository {
  late PreferencesManager _preferences;
  late Client _client;

  RefreshTokenRepository(
      {required PreferencesManager preferencesManager, required Client client}) {
    this._preferences = preferencesManager;
    this._client = client;
  }

  Future<Either<HttpError, dynamic>> refreshToken() async {
    try {
      final result = await _client.dio.post<List<dynamic>>(
          _REFRESH_TOKEN_SERVICE);
      return right(
        result.data?.map((e) => Photo.fromJson(e)).toList() ?? [],
      );
    } on DioError catch (exception) {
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
