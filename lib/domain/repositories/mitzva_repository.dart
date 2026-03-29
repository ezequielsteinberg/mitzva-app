import 'package:dartz/dartz.dart';
import 'package:template/config/networking/error/http_error.dart';
import 'package:template/domain/entities/mitzva_data.dart';

abstract class MitzvaRepository {
  Future<Either<HttpError, MitzvaData>> getMitzvaData();
  Future<Either<HttpError, void>> saveMitzvaData({required MitzvaData data});
}
