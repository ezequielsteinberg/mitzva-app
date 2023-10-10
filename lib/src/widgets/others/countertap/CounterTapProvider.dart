
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CounterTapProvider extends StateNotifier<int> {

  CounterTapProvider() : super(0);

  void addTap() => state++;

  void subtractTap() => state--;
}

final counterTapProvider = StateNotifierProvider<CounterTapProvider, int>(
  (ref) => CounterTapProvider(),
);
