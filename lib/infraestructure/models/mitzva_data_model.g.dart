// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mitzva_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MitzvaDataModel _$MitzvaDataModelFromJson(Map<String, dynamic> json) =>
    _MitzvaDataModel(
      tzedaka: (json['tzedaka'] as num).toDouble(),
      velas: (json['velas'] as num).toInt(),
      tefilin: (json['tefilin'] as num).toInt(),
      mitzvotDelDia: (json['mitzvotDelDia'] as num).toInt(),
      jabrutot: (json['jabrutot'] as List<dynamic>)
          .map((e) => JabrutaModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      lugar: json['lugar'] as String,
      notas: json['notas'] as String,
    );

Map<String, dynamic> _$MitzvaDataModelToJson(_MitzvaDataModel instance) =>
    <String, dynamic>{
      'tzedaka': instance.tzedaka,
      'velas': instance.velas,
      'tefilin': instance.tefilin,
      'mitzvotDelDia': instance.mitzvotDelDia,
      'jabrutot': instance.jabrutot,
      'lugar': instance.lugar,
      'notas': instance.notas,
    };
