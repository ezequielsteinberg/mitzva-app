import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../extensions/DynamicExtensions.dart';
import '../networking/HttpError.dart';

abstract class BaseStateNotifier<S, A> extends StateNotifier<S> {
  late Ref ref;

  BaseStateNotifier({required S state, required this.ref}) : super(state);

  Future<void> callService<T>({
    required Future<Either<HttpError, T>> Function() service,
    required Function(T) onSuccess,
    Function(HttpError)? onCustomError,
  }) async {
    final result = await service.call();
    result.fold(
      (error) => {
        onCustomError.let(
          notNull: (value) {
            value.call(error);
          },
          isNull: () => {},
        )
      },
      (successResponse) => {
        onSuccess.call(successResponse),
      },
    );
  }

  void sendAction({required A action});

  void showError(String error) =>
      ref.read(alertErrorProvider.notifier).showError("$error");
}

class AlertErrorProvider extends StateNotifier<String?> {
  AlertErrorProvider({String? state}) : super(null);

  void showError(String error) => state = error;
}

final alertErrorProvider =
    StateNotifierProvider.autoDispose<AlertErrorProvider, String?>(
  (ref) => AlertErrorProvider(),
);
