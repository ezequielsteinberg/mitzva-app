import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:template/domain/entities/photo.dart';
import 'package:template/domain/use_cases/get_photos_use_case.dart';
import 'package:template/src/flows/home/states/HomeDestination.dart';
import '../../../core/base/BaseStateNotifier.dart';
import '../../../core/base_widgets/ContentStateWidget.dart';
import '../../../widgets/others/countertap/CounterTapProvider.dart';
import '../states/HomeAction.dart';
import '../states/HomeState.dart';

class HomeProvider extends BaseStateNotifier<HomeState, HomeAction> {
  late CounterTapProvider _counterTapProvider;
  late GetPhotosUseCase getPhotoUseCase;

  HomeProvider({
    required this.getPhotoUseCase,
    required CounterTapProvider counterTapProvider,
    required super.ref,
  }) : super(
          state: const HomeState(),
        ) {
    _counterTapProvider = counterTapProvider;
    init();
  }

  void init() async {
    super.callService<List<Photo>>(
      service: () => getPhotoUseCase(),
      onSuccess: (photos) {
        sendAction(
          action: HomeAction.load(photos: photos),
        );
      },
      onCustomError: (error) {
        sendAction(action: HomeAction.showError(error.message ?? ''));
      },
    );
  }

  void onTap(int index) => _counterTapProvider.addTap();

  void hideError() {
    sendAction(action: const HomeAction.hideError());
  }

  void clearDestination() {
    sendAction(action: const HomeAction.clearDestination());
  }

  void onTapPhoto({required Photo photo}) {
    sendAction(
      action: HomeAction.goto(
        destination: HomeDestination.gotoDetail(
          photoId: photo.id,
        ),
      ),
    );
  }

  @override
  void sendAction({required HomeAction action}) {
    action.map(
      showLoading: (_) {
        state = state.copyWith(contentState: ContentState.LOADING);
      },
      showError: (action) {
        state = state.copyWith(showError: action.error);
      },
      load: (action) {
        state = state.copyWith(
          photos: action.photos,
          contentState: ContentState.SHOW_CONTENT,
        );
      },
      hideError: (_) {
        state = state.copyWith(showError: null);
      },
      clearDestination: (_) {
        state = state.copyWith(destination: null);
      },
      goto: (action) {
        state = state.copyWith(destination: action.destination);
      },
    );
  }
}

final homeProvider = StateNotifierProvider<HomeProvider, HomeState>(
  (ref) {
    return HomeProvider(
      counterTapProvider: ref.watch(counterTapProvider.notifier),
      getPhotoUseCase: ref.watch(getPhotosUseCase),
      ref: ref,
    );
  },
);
