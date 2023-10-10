import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:template/src/core/base_widgets/ContentStateWidget.dart';
import 'package:template/src/flows/detail/states/DetailAction.dart';

import '../../../core/base/BaseStateNotifier.dart';
import '../../../models/Photo.dart';
import '../../../repositories/HomeRepository.dart';
import '../states/DetailState.dart';

class DetailProvider extends BaseStateNotifier<DetailState, DetailAction> {
  late IHomeRepository _homeRepository;

  DetailProvider({required IHomeRepository homeRepository, required Ref ref})
      : super(
          state: const DetailState(),
          ref: ref,
        ) {
    _homeRepository = homeRepository;
  }

  void init(int id) async {
    super.callService<Photo>(
      service: () => _homeRepository.getById(id),
      onSuccess: (photo) {
        sendAction(
          action: DetailAction.loadPhoto(photo: photo),
        );
      },
      onCustomError: (error) {
        sendAction(
          action: DetailAction.showError(error.message ?? ""),
        );
      },
    );
  }

  void addLike() {
    sendAction(
      action: const DetailAction.like(),
    );
  }

  void unLike() {
    sendAction(
      action: const DetailAction.unLike(),
    );
  }

  @override
  void sendAction({required DetailAction action}) {
    action.map(
      showLoading: (_) {
        state = state.copyWith(contentState: ContentState.LOADING);
      },
      hideError: (_) {
        state = state.copyWith(showError: null);
      },
      showError: (action) {
        state = state.copyWith(showError: action.error);
      },
      loadPhoto: (action) {
        state = state.copyWith(
          photo: action.photo,
          contentState: ContentState.SHOW_CONTENT,
        );
      },
      like: (_) {
        state = state.copyWith(like: state.like + 1);
      },
      unLike: (_) {
        state = state.copyWith(unLike: state.unLike + 1);
      },
    );
  }
}

final detailProvider =
    StateNotifierProvider.autoDispose<DetailProvider, DetailState>(
  (ref) => DetailProvider(
      homeRepository: ref.watch(homeRepositoryProvider), ref: ref),
);
