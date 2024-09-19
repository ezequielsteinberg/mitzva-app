
import 'package:freezed_annotation/freezed_annotation.dart';


part 'HomeDestination.freezed.dart';

@freezed
abstract class HomeDestination with _$HomeDestination {
  const factory HomeDestination.gotoDetail({required int photoId}) = _GotoDetail;
}
