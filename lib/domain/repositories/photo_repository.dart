import 'package:dartz/dartz.dart';
import 'package:template/domain/entities/photo.dart';
import 'package:template/src/core/networking/HttpError.dart';

abstract class PhotoRepository {
  Future<Either<HttpError, Photo>> getPhotoById({required int id});

  Future<Either<HttpError, List<Photo>>> getPhotos();
}
