import 'package:dartz/dartz.dart';
import 'package:template/src/core/networking/HttpError.dart';

abstract class BaseUseCase<Type, Params> {
  Future<Either<HttpError, Type>> call({required Params params});
}
