import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../presentation/base/loading/Loading.dart';
import '../ui_system/AppColors.dart';

enum ContentState {
  LOADING,
  LOADING_OVERLAY,
  SHOW_CONTENT,
  NETWORK_ERROR,
  GENERAL_ERROR
}

class ContentStateWidget extends HookConsumerWidget {
  late ContentState state;
  late Widget content;
  bool showAppBarWithLoadingState = false;
  PreferredSizeWidget? appBar;
  Widget? customLoading;

  ContentStateWidget({
    required this.state,
    required this.content,
    this.customLoading,
    this.appBar,
    this.showAppBarWithLoadingState = false,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: _canShowContent(state: state) || showAppBarWithLoadingState
          ? appBar
          : null,
      body: Container(
        color: AppColors.white,
        width: size.width,
        height: size.height,
        child: Stack(
          children: [
            if (state == ContentState.LOADING) customLoading ?? const Loading(),
            if (_canShowContent(state: state))
              FadeIn(
                duration: const Duration(milliseconds: 350),
                delay: const Duration(milliseconds: 150),
                child: content,
              ),
            if (state == ContentState.LOADING_OVERLAY)
              SizedBox(
                width: size.width,
                height: size.height,
              ),
          ],
        ),
      ),
    );
  }

  bool _canShowContent({required ContentState state}) {
    return state == ContentState.SHOW_CONTENT ||
        state == ContentState.LOADING_OVERLAY;
  }
}
