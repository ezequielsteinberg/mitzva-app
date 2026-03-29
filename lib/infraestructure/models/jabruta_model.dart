import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:template/domain/entities/jabruta.dart';

part 'jabruta_model.freezed.dart';
part 'jabruta_model.g.dart';

@freezed
abstract class JabrutaModel with _$JabrutaModel {
  const JabrutaModel._();

  const factory JabrutaModel({
    required String id,
    required String name,
    required String motherName,
  }) = _JabrutaModel;

  factory JabrutaModel.fromJson(Map<String, dynamic> json) =>
      _$JabrutaModelFromJson(json);

  factory JabrutaModel.fromEntity(Jabruta entity) {
    return JabrutaModel(
      id: entity.id,
      name: entity.name,
      motherName: entity.motherName,
    );
  }

  Jabruta toEntity() {
    return Jabruta(id: id, name: name, motherName: motherName);
  }
}
