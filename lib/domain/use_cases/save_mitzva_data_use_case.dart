import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:template/config/base/base_use_case.dart';
import 'package:template/config/networking/error/http_error.dart' show HttpError;
import 'package:template/domain/entities/mitzva_data.dart';
import 'package:template/domain/repositories/mitzva_repository.dart';
import 'package:template/infraestructure/repositories/mitzva_repository_impl.dart';

class SaveMitzvaDataUseCase extends BaseUseCase<void, MitzvaData> {
  final MitzvaRepository mitzvaRepository;

  SaveMitzvaDataUseCase({required this.mitzvaRepository});

  @override
  Future<Either<HttpError, void>> call({required MitzvaData params}) {
    return mitzvaRepository.saveMitzvaData(data: params);
  }
}

final saveMitzvaDataUseCase = Provider(
  (ref) => SaveMitzvaDataUseCase(mitzvaRepository: ref.watch(mitzvaRepositoryProvider)),
);
