import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:template/src/core/base/BaseHookConsumer.dart';
import 'package:template/src/core/base_widgets/ContentStateWidget.dart';

import '../../../core/base/BaseConsumerStateful.dart';
import '../../../core/ui_system/AppColors.dart';
import '../../../core/ui_system/AppDimens.dart';
import '../../../core/ui_system/AppTextStyles.dart';
import '../../../widgets/cards/PhotoCardWidget.dart';
import '../../../widgets/others/countertap/CounterTapWidget.dart';
import '../providers/DetailProvider.dart';
import '../states/DetailState.dart';

class DetailPage extends StatefulHookConsumerWidget {
  late int id;

  DetailPage({
    super.key,
    required this.id,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _DetailPageState();
}

class _DetailPageState extends BaseConsumerState<DetailPage> {

  @override
  void initState() {
    ref.read(detailProvider.notifier).init(id:widget.id);
    super.initState();
  }

  @override
  Widget buildView(BuildContext context) {
    final state = ref.watch(detailProvider);

    return SafeArea(
      child: ContentStateWidget(
        state: state.contentState,
        appBar: AppBar(
          title: AppBarText(
            'detail_title'.tr(),
          ),
          backgroundColor: AppColors.background,
          elevation: AppDimens.elevationMin,
          automaticallyImplyLeading: false,
          leading: GestureDetector(
            child: const Icon(
              Icons.arrow_back,
              color: Colors.black,
            ),
            onTap: () {
              GoRouter.of(context).pop();
            },
          ),
        ),
        content: _DetailContent(
          detailState: state,
        ),
      ),
    );
  }
}

class _DetailContent extends BaseHookConsumer {
  late DetailState detailState;

  _DetailContent({
    required this.detailState,
  });

  @override
  Widget buildView(BuildContext context, WidgetRef ref) {
    final photo = detailState.photo;

    return Column(
      children: [
        const CounterTapWidget(),
        if (photo != null)
          PhotoCardWidget(
            photo: photo,
          ),
        _buildButtons(),
      ],
    );
  }

  Widget _buildButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ElevatedButton(
          onPressed: () {
            ref.read(detailProvider.notifier).unLike();
          },
          style: const ButtonStyle(),
          child: Text(
            'dislike_button'.tr(
              args: [
                detailState.unLike.toString(),
              ],
            ),
          ),
        ),
        const SizedBox(
          width: 20,
        ),
        ElevatedButton(
          onPressed: () {
            ref.read(detailProvider.notifier).addLike();
          },
          child: Text(
            'like_button'.tr(
              args: [
                detailState.like.toString(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
