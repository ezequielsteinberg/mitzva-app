import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:template/domain/entities/photo.dart';
import '../../../core/base_widgets/ContentStateWidget.dart';
part 'DetailState.freezed.dart';

@freezed
class DetailState with _$DetailState {
 const factory DetailState({
  @Default(ContentState.LOADING) ContentState contentState,
  @Default(null) Photo? photo,
  @Default(0) int like,
  @Default(0) int unLike,
  String? showError,
 }) = _DetailState;
}