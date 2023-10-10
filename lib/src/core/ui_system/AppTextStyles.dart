import 'package:flutter/material.dart';

import 'AppColors.dart';

class PrimaryTitle extends Text {
  PrimaryTitle(
    String text, {super.key,
    Color? color,
    TextAlign? textAlign,
  }) : super(
          text,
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
    String text, {super.key,
    Color? color,
    TextAlign? textAlign,
  }) : super(
          text,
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
    String text, {super.key,
    Color? color,
    TextAlign? textAlign,
  }) : super(
          text,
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
    String text, {super.key,
    Color? color,
    TextAlign? textAlign,
  }) : super(
          text,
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
    String text, {super.key,
    Color? color,
    TextAlign? textAlign,
  }) : super(
          text,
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
    String text, {super.key,
    Color? color,
    TextAlign? textAlign,
  }) : super(
          text,
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w400,
            color: color ?? AppColors.black,
          ),
          textAlign: textAlign ?? TextAlign.center,
        );
}
