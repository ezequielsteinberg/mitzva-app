import 'package:animate_do/animate_do.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:template/domain/entities/photo.dart';
import 'package:template/src/core/base_widgets/ContentStateWidget.dart';
import 'package:template/src/core/extensions/DynamicExtensions.dart';
import 'package:template/src/core/navigation/NavigationManager.dart';
import 'package:template/src/flows/home/states/HomeDestination.dart';
import 'package:template/src/flows/home/states/HomeState.dart';
import '../../../core/base/BaseHookConsumer.dart';
import '../../../core/base_widgets/Alerts.dart';
import '../../../core/ui_system/AppColors.dart';
import '../../../core/ui_system/AppDimens.dart';
import '../../../core/ui_system/AppTextStyles.dart';
import '../../../widgets/cards/PhotoCardWidget.dart';
import '../../../widgets/others/countertap/CounterTapWidget.dart';
import '../providers/HomeProvider.dart';

class HomePage extends BaseHookConsumer {
  HomePage({
    super.key,
  });

  @override
  Widget buildView(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeProvider);

    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        state.showError.let(
          notNull: (errorMessage) {
            showAlertError(context: context, message: errorMessage);
            ref.read(homeProvider.notifier).hideError();
          },
        );

        state.destination.let(
          notNull: (destination) {
            _navigation(
              destination: destination,
              context: context,
            );
          },
        );
      },
    );

    return SafeArea(
      child: ContentStateWidget(
        appBar: AppBar(
          title: AppBarText(
            'home_title'.tr(),
          ),
          backgroundColor: AppColors.background,
          elevation: AppDimens.elevationMin,
        ),
        state: state.contentState,
        content: _HomeContent(
          state: state,
        ),
      ),
    );
  }

  void _navigation({
    required BuildContext context,
    required HomeDestination destination,
  }) {
    ref.read(homeProvider.notifier).clearDestination();
    destination.map(
      gotoDetail: (params) {
        context.goNamed(
          Pages.DETAIL.getKey(),
          pathParameters: {
            'id': params.photoId.toString(),
          },
        );
      },
    );
  }
}

class _HomeContent extends BaseHookConsumer {
  late HomeState state;

  _HomeContent({required this.state});

  @override
  Widget buildView(BuildContext context, WidgetRef ref) {
    return _ListPhoto(
      photos: state.photos,
    );
  }
}

class _ListPhoto extends HookConsumerWidget {
  late List<Photo> photos;

  _ListPhoto({required this.photos});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        const CounterTapWidget(),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(AppDimens.smallMargin),
            itemCount: photos.length,
            itemBuilder: (BuildContext context, int index) {
              return ElasticIn(
                delay: const Duration(milliseconds: 150),
                child: PhotoCardWidget(
                  photo: photos[index],
                  onClick: (photo) {
                    ref.read(homeProvider.notifier).onTapPhoto(photo: photo);
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
