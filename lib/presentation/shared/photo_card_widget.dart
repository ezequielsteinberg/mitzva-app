import 'package:animate_do/animate_do.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:template/domain/entities/photo.dart';

import '../../src/core/ui_system/AppColors.dart';
import '../../src/core/ui_system/AppDimens.dart';
import '../../src/core/ui_system/AppImages.dart';
import '../../src/core/ui_system/AppTextStyles.dart';

class PhotoCardWidget extends StatelessWidget {
  late Photo _photo;
  Function(Photo)? _onClick;

  PhotoCardWidget({
    super.key,
    required Photo photo,
    Function(Photo)? onClick,
  }) {
    _photo = photo;
    _onClick = onClick;
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Material(
          child: InkWell(
            highlightColor: AppColors.green,
            onTap: () => _onClick?.call(_photo),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimens.smallMargin),
              ),
              elevation: AppDimens.elevationMedium,
              shadowColor: AppColors.shadow,
              child: Column(
                children: [
                  _buildImage(),
                  _buildPhotoTitle(),
                  _buildAlbum(),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildImage() {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topRight: Radius.circular(AppDimens.smallMargin),
        topLeft: Radius.circular(AppDimens.smallMargin),
      ),
      clipBehavior: Clip.antiAlias,
      child: FadeInImage(
        height: 200,
        width: double.infinity,
        image: NetworkImage(_photo.url, scale: 1),
        placeholder: imagePlaceholder,
        imageErrorBuilder: (context, error, _) => Container(
          child: notPhoto,
        ),
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildPhotoTitle() {
    return Container(
      alignment: Alignment.bottomLeft,
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimens.smallMargin,
        vertical: AppDimens.mediumMargin,
      ),
      child: SecondTitle(
        _photo.title,
        textAlign: TextAlign.start,
      ),
    );
  }

  Widget _buildAlbum() {
    return Container(
      alignment: Alignment.bottomLeft,
      margin: const EdgeInsets.only(
        right: AppDimens.smallMargin,
        left: AppDimens.smallMargin,
        bottom: AppDimens.smallMargin,
      ),
      child: Row(
        children: [
          SecondText(
            'album'.tr(
              args: [
                _photo.albumId.toString(),
              ],
            ),
          ),
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              child: ZoomIn(
                delay: const Duration(milliseconds: 250),
                child: const Icon(
                  Icons.photo_camera_outlined,
                  color: AppColors.orangeAccent,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
