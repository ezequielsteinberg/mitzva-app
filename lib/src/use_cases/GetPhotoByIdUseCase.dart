import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:template/src/core/networking/HttpError.dart';
import 'package:template/src/services/PhotoService.dart';

import '../models/Photo.dart';

class GetPhotoByIdUseCase {
  final PhotoService photoService;

  GetPhotoByIdUseCase({required this.photoService});

  Future<Either<HttpError, Photo>> call(int id) async {
    try {
      final result = await photoService.getById(id);
      return right(result);
    } on DioException catch (exception) {
      return left(
        HttpError.dioError(
          exception,
        ),
      );
    }
  }
}

final getPhotoByIdUseCase = Provider<GetPhotoByIdUseCase>(
  (ref) => GetPhotoByIdUseCase(
    photoService: ref.watch(photoService),
  ),
);
