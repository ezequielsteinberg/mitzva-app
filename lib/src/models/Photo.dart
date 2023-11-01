import 'package:json_annotation/json_annotation.dart';

part 'Photo.g.dart';

@JsonSerializable()
class Photo {
  @JsonKey(name: 'albumId')
  late int albumId;
  @JsonKey(name: 'id')
  late int id;
  @JsonKey(name: 'title')
  late String title;
  @JsonKey(name: 'url')
  late String url;
  @JsonKey(name: 'thumbnailUrl')
  late String thumbnailUrl;

  Photo({
    required this.albumId,
    required this.id,
    required this.title,
    required this.url,
    required this.thumbnailUrl,
  });

  factory Photo.fromJson(Map<String, dynamic> json) => _$PhotoFromJson(json);

  Map<String, dynamic> toJson() => _$PhotoToJson(this);
}
