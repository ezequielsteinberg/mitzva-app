import 'dart:convert';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:template/domain/data_sources/mitzva_data_source.dart';
import 'package:template/domain/entities/mitzva_data.dart';
import 'package:template/infraestructure/managers/preferences_manager_impl.dart';
import 'package:template/infraestructure/models/mitzva_data_model.dart';

const _KEY_MITZVA_DATA = 'KEY_MITZVA_DATA';

class LocalMitzvaDataSourceImpl implements MitzvaDataSource {
  final SharedPreferences sharedPreferences;

  LocalMitzvaDataSourceImpl({required this.sharedPreferences});

  @override
  Future<MitzvaData> getMitzvaData() async {
    final String? dataStr = sharedPreferences.getString(_KEY_MITZVA_DATA);
    if (dataStr != null) {
      final json = jsonDecode(dataStr);
      final model = MitzvaDataModel.fromJson(json);
      return model.toEntity();
    }
    return MitzvaData.empty(); // Retorna un estado inicial si no hay data
  }

  @override
  Future<void> saveMitzvaData({required MitzvaData data}) async {
    final model = MitzvaDataModel.fromEntity(data);
    final String jsonStr = jsonEncode(model.toJson());
    await sharedPreferences.setString(_KEY_MITZVA_DATA, jsonStr);
  }
}

final mitzvaDataSourceProvider = Provider<MitzvaDataSource>(
  (ref) => LocalMitzvaDataSourceImpl(
    sharedPreferences: ref.watch(sharedPreferencesProvider),
  ),
);
