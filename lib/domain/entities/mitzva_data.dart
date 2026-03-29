import 'package:template/domain/entities/jabruta.dart';

class MitzvaData {
  final double tzedaka;
  final int velas;
  final int tefilin;
  final int mitzvotDelDia;
  final List<Jabruta> jabrutot;
  final String lugar;
  final String notas;

  MitzvaData({
    required this.tzedaka,
    required this.velas,
    required this.tefilin,
    required this.mitzvotDelDia,
    required this.jabrutot,
    required this.lugar,
    required this.notas,
  });

  factory MitzvaData.empty() {
    return MitzvaData(
      tzedaka: 0,
      velas: 0,
      tefilin: 0,
      mitzvotDelDia: 0,
      jabrutot: [],
      lugar: '',
      notas: '',
    );
  }

  MitzvaData copyWith({
    double? tzedaka,
    int? velas,
    int? tefilin,
    int? mitzvotDelDia,
    List<Jabruta>? jabrutot,
    String? lugar,
    String? notas,
  }) {
    return MitzvaData(
      tzedaka: tzedaka ?? this.tzedaka,
      velas: velas ?? this.velas,
      tefilin: tefilin ?? this.tefilin,
      mitzvotDelDia: mitzvotDelDia ?? this.mitzvotDelDia,
      jabrutot: jabrutot ?? this.jabrutot,
      lugar: lugar ?? this.lugar,
      notas: notas ?? this.notas,
    );
  }
}
