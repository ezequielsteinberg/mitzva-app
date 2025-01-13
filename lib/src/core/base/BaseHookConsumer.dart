import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'BaseStateNotifier.dart';

abstract class BaseHookConsumer extends HookConsumerWidget {
  late WidgetRef ref;

  BaseHookConsumer({
    super.key,
  });

  Widget buildView(BuildContext context, WidgetRef ref);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    this.ref = ref;
    return buildView(context, ref);
  }

  void subscribeAlertError(BuildContext context) {
    ref.listen<String?>(
      alertErrorProvider,
      (previous, next) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.toString()),
            backgroundColor: Colors.red.withOpacity(0.7),
          ),
        );
      },
    );
  }
}
