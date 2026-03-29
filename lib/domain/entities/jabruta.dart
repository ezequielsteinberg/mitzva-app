class Jabruta {
  final String id;
  final String name;
  final String motherName;

  Jabruta({
    required this.id,
    required this.name,
    required this.motherName,
  });

  Jabruta copyWith({
    String? id,
    String? name,
    String? motherName,
  }) {
    return Jabruta(
      id: id ?? this.id,
      name: name ?? this.name,
      motherName: motherName ?? this.motherName,
    );
  }
}
