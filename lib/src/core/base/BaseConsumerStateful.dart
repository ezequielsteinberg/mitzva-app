
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'BaseStateNotifier.dart';

abstract class BaseConsumerState<T extends ConsumerStatefulWidget>
    extends ConsumerState<T> {
  Widget buildView(BuildContext context);

  @override
  Widget build(BuildContext context) {
    ref.listen<String?>(
      alertErrorProvider,
      (previous, next) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Value is $next')),
        );
      },
    );
    return buildView(context);
  }
}
