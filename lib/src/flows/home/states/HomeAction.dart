
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:template/domain/entities/photo.dart';
import 'package:template/src/flows/home/states/HomeDestination.dart';

part 'HomeAction.freezed.dart';

@freezed
abstract class HomeAction with _$HomeAction {
  const factory HomeAction.showLoading() = _Loading;
  const factory HomeAction.hideError() = _HideError;
  const factory HomeAction.showError(String error) = _ShowError;
  const factory HomeAction.clearDestination() = _ClearDestination;
  const factory HomeAction.goto({required HomeDestination destination}) = _Goto;
  const factory HomeAction.load({@Default([]) List<Photo> photos}) = _Load;
}

