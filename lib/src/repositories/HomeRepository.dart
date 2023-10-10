
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../core/networking/Client.dart';
import '../core/networking/HttpError.dart';
import '../models/Photo.dart';

const _GET_ALBUMS = "photos";
const _GET_PHOTO_BY_ID = "photos/{id}";

abstract class IHomeRepository {
  Future<Either<HttpError, List<Photo>>> getPhotos();

  Future<Either<HttpError, Photo>> getById(int id);
}

class HomeRepository extends IHomeRepository {
  late Client _client;

  HomeRepository({required Client client}) {
    _client = client;
  }

  @override
  Future<Either<HttpError, List<Photo>>> getPhotos() async {
    try {
      final result = await _client.dio.get<List<dynamic>>(_GET_ALBUMS);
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

  @override
  Future<Either<HttpError, Photo>> getById(int id) async {
    try {
      final result = await _client.dio
          .get<dynamic>(_GET_PHOTO_BY_ID.replaceAll("{id}", id.toString()));
      return right(Photo.fromJson(result.data));
    } on DioException catch (exception) {
      return left(
        HttpError.dioError(
          exception,
        ),
      );
    }
  }
}

final homeRepositoryProvider = Provider<IHomeRepository>(
  (ref) => HomeRepository(
    client: ref.watch(httpClientProvider),
  ),
);
