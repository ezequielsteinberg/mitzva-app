import 'package:flutter/material.dart';

import 'AppColors.dart';

class PrimaryTitle extends Text {
  PrimaryTitle(
    super.text, {super.key,
    Color? color,
    TextAlign? textAlign,
  }) : super(
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color ?? AppColors.black,
          ),
          textAlign: textAlign ?? TextAlign.center,
        );
}

class SecondTitle extends Text {
  SecondTitle(
    super.text, {super.key,
    Color? color,
    TextAlign? textAlign,
  }) : super(
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color ?? AppColors.black,
          ),
          textAlign: textAlign ?? TextAlign.center,
        );
}

class PrimaryText extends Text {
  PrimaryText(
    super.text, {super.key,
    Color? color,
    TextAlign? textAlign,
  }) : super(
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color ?? AppColors.black,
          ),
          textAlign: textAlign ?? TextAlign.center,
        );
}

class SecondText extends Text {
  SecondText(
    super.text, {super.key,
    Color? color,
    TextAlign? textAlign,
  }) : super(
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color ?? AppColors.black,
          ),
          textAlign: textAlign ?? TextAlign.center,
        );
}

class TertiaryText extends Text {
  TertiaryText(
    super.text, {super.key,
    Color? color,
    TextAlign? textAlign,
  }) : super(
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: color ?? AppColors.black,
          ),
          textAlign: textAlign ?? TextAlign.center,
        );
}

class AppBarText extends Text {
  AppBarText(
    super.text, {super.key,
    Color? color,
    TextAlign? textAlign,
  }) : super(
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w400,
            color: color ?? AppColors.black,
          ),
          textAlign: textAlign ?? TextAlign.center,
        );
}
