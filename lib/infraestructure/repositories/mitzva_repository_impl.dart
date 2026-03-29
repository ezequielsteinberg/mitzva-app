import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:template/config/networking/error/http_error.dart' show HttpError;
import 'package:template/domain/data_sources/mitzva_data_source.dart';
import 'package:template/domain/entities/mitzva_data.dart';
import 'package:template/domain/repositories/mitzva_repository.dart';
import 'package:template/infraestructure/data_sources/local_mitzva_data_source_impl.dart';

class MitzvaRepositoryImpl implements MitzvaRepository {
  final MitzvaDataSource dataSource;

  MitzvaRepositoryImpl({required this.dataSource});

  @override
  Future<Either<HttpError, MitzvaData>> getMitzvaData() async {
    try {
      final result = await dataSource.getMitzvaData();
      return right(result);
    } catch (e) {
      return left(HttpError(code: 'local_fetch_error', message: 'Error fetching local data: $e'));
    }
  }

  @override
  Future<Either<HttpError, void>> saveMitzvaData({required MitzvaData data}) async {
    try {
      await dataSource.saveMitzvaData(data: data);
      return right(null);
    } catch (e) {
      return left(HttpError(code: 'local_save_error', message: 'Error saving local data: $e'));
    }
  }
}

final mitzvaRepositoryProvider = Provider<MitzvaRepository>(
  (ref) => MitzvaRepositoryImpl(
    dataSource: ref.watch(mitzvaDataSourceProvider),
  ),
);
