import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/ui_system/AppDimens.dart';
import '../../../core/ui_system/AppTextStyles.dart';
import 'CounterTapProvider.dart';

class CounterTapWidget extends HookConsumerWidget {
  const CounterTapWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final int counterTapState = ref.watch(counterTapProvider);

    return Column(
      children: [
        PrimaryTitle(
          'tap_counter'.tr(),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            _buildButton(
              icon: Icons.remove,
              onClick: () {
                ref.read(counterTapProvider.notifier).subtractTap();
              },
            ),
            SecondTitle('$counterTapState'),
            _buildButton(
              icon: Icons.add,
              onClick: () {
                ref.read(counterTapProvider.notifier).addTap();
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildButton({required IconData icon, required Function onClick}) {
    return GestureDetector(
      onTap: () {
        onClick.call();
      },
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: AppDimens.smallMargin),
          child: Icon(
            icon,
            size: 25,
          ),
        ),
      ),
    );
  }
}
