import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:template/src/core/networking/HttpError.dart';
import 'package:template/src/services/PhotoService.dart';

import '../models/Photo.dart';

class GetPhotoUseCase {
  final PhotoService photoService;

  GetPhotoUseCase({required this.photoService});

  Future<Either<HttpError, List<Photo>>> call() async {
    try {
      final result = await photoService.getPhotos();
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

final getPhotoUseCase = Provider<GetPhotoUseCase>(
  (ref) => GetPhotoUseCase(
    photoService: ref.watch(photoService),
  ),
);
