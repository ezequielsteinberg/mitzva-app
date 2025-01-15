import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:template/domain/entities/photo.dart';

part 'DetailAction.freezed.dart';

@freezed
abstract class DetailAction with _$DetailAction {
 const factory DetailAction.showLoading() = _Loading;

 const factory DetailAction.hideError() = _HideError;

 const factory DetailAction.showError(String error) = _ShowError;

 const factory DetailAction.loadPhoto({required Photo photo}) = _LoadPhoto;

 const factory DetailAction.like() = _Like;

 const factory DetailAction.unLike() = _UnLike;

 const factory DetailAction.test() = _Test;
}
