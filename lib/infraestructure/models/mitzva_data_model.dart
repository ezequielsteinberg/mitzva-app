import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:template/domain/entities/mitzva_data.dart';
import 'package:template/infraestructure/models/jabruta_model.dart';

part 'mitzva_data_model.freezed.dart';
part 'mitzva_data_model.g.dart';

@freezed
abstract class MitzvaDataModel with _$MitzvaDataModel {
  const MitzvaDataModel._();

  const factory MitzvaDataModel({
    required double tzedaka,
    required int velas,
    required int tefilin,
    required int mitzvotDelDia,
    required List<JabrutaModel> jabrutot,
    required String lugar,
    required String notas,
  }) = _MitzvaDataModel;

  factory MitzvaDataModel.fromJson(Map<String, dynamic> json) =>
      _$MitzvaDataModelFromJson(json);

  factory MitzvaDataModel.fromEntity(MitzvaData entity) {
    return MitzvaDataModel(
      tzedaka: entity.tzedaka,
      velas: entity.velas,
      tefilin: entity.tefilin,
      mitzvotDelDia: entity.mitzvotDelDia,
      jabrutot: entity.jabrutot.map((e) => JabrutaModel.fromEntity(e)).toList(),
      lugar: entity.lugar,
      notas: entity.notas,
    );
  }

  MitzvaData toEntity() {
    return MitzvaData(
      tzedaka: tzedaka,
      velas: velas,
      tefilin: tefilin,
      mitzvotDelDia: mitzvotDelDia,
      jabrutot: jabrutot.map((e) => e.toEntity()).toList(),
      lugar: lugar,
      notas: notas,
    );
  }
}
