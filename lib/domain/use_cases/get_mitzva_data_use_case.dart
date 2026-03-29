import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:template/config/base/base_use_case.dart';
import 'package:template/config/networking/error/http_error.dart' show HttpError;
import 'package:template/domain/entities/mitzva_data.dart';
import 'package:template/domain/repositories/mitzva_repository.dart';
import 'package:template/infraestructure/repositories/mitzva_repository_impl.dart';

class GetMitzvaDataUseCase extends BaseUseCase<MitzvaData, void> {
  final MitzvaRepository mitzvaRepository;

  GetMitzvaDataUseCase({required this.mitzvaRepository});

  @override
  Future<Either<HttpError, MitzvaData>> call({void params}) {
    return mitzvaRepository.getMitzvaData();
  }
}

final getMitzvaDataUseCase = Provider(
  (ref) => GetMitzvaDataUseCase(mitzvaRepository: ref.watch(mitzvaRepositoryProvider)),
);
