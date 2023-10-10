import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:template/src/core/ui_system/AppTextStyles.dart';

import '../ui_system/AppColors.dart';
import '../ui_system/AppImages.dart';

enum AlertType { ERROR, SUCCESS, WARNING }

void showAlertError({
  required BuildContext context,
  required String message,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: _getBackgroundColor(alertType: AlertType.ERROR),
      content: _AlertContent(
        message: message,
        alertType: AlertType.ERROR,
      ),
    ),
  );
}

void showAlertWarning({
  required BuildContext context,
  required String message,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: _getBackgroundColor(alertType: AlertType.WARNING),
      content: _AlertContent(
        message: message,
        alertType: AlertType.WARNING,
      ),
    ),
  );
}

void showAlertSuccess({
  required BuildContext context,
  required String message,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: _getBackgroundColor(alertType: AlertType.SUCCESS),
      content: _AlertContent(
        message: message,
        alertType: AlertType.SUCCESS,
      ),
    ),
  );
}

class _AlertContent extends StatelessWidget {
  late AlertType alertType;
  late String message;

  _AlertContent({
    Key? key,
    required this.alertType,
    required this.message,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _getIcon(alertType: alertType),
          Expanded(
            child: PrimaryTitle(
              message,
              color: AppColors.white,
            ),
          )
        ],
      ),
    );
  }
}

Color _getBackgroundColor({required AlertType alertType}) {
  switch (alertType) {
    case AlertType.ERROR:
      return AppColors.red.withOpacity(0.9);
    case AlertType.SUCCESS:
      return AppColors.green.withOpacity(0.9);
    case AlertType.WARNING:
      return Colors.orange.withOpacity(0.9);
  }
}

SvgPicture _getIcon({required AlertType alertType}) {
  switch (alertType) {
    case AlertType.ERROR:
      return error;
    case AlertType.SUCCESS:
      return successIcon;
    case AlertType.WARNING:
      return warning;
  }
}
