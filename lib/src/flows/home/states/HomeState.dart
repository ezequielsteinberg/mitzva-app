import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:template/domain/entities/photo.dart';
import 'package:template/src/core/base_widgets/ContentStateWidget.dart';
import 'HomeDestination.dart';

part 'HomeState.freezed.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState({
    @Default(ContentState.LOADING) ContentState contentState,
    @Default([]) List<Photo> photos,
    @Default(null) HomeDestination? destination,
    String? showError,
  }) = _HomeState;
}
