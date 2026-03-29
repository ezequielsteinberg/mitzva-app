import 'package:template/domain/entities/mitzva_data.dart';

abstract class MitzvaDataSource {
  Future<MitzvaData> getMitzvaData();
  Future<void> saveMitzvaData({required MitzvaData data});
}
