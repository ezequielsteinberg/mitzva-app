
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:template/src/core/base_widgets/ContentStateWidget.dart';

import '../../../models/Photo.dart';

part "HomeDestination.freezed.dart";

@freezed
abstract class HomeDestination with _$HomeDestination {
  const factory HomeDestination.gotoDetail({required int photoId}) = _GotoDetail;
}
