import 'package:flutter/material.dart';
import '../core/app_export.dart';
extension on TextStyle {
  TextStyle get manrope {
    return copyWith(fontFamily: 'Manrope');
  }
}
class CustomTextStyles {
  static TextStyle get bodyLargeGray200 => theme.textTheme.bodyLarge!.copyWith(
    color: appTheme.gray200,
    fontSize: 18.fSize,
  );
  static TextStyle get bodyMediumGray200 =>
      theme.textTheme.bodyMedium!.copyWith(color: appTheme.gray200);
  static TextStyle get bodyMediumGray50 =>
      theme.textTheme.bodyMedium!.copyWith(color: appTheme.gray50);
  static TextStyle get headlineSmallRegular =>
      theme.textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.w400);
  static TextStyle get headlineSmallSemiBold =>
      theme.textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.w600);
  static TextStyle get labelMediumGray200 =>
      theme.textTheme.labelMedium!.copyWith(color: appTheme.gray200);
  static TextStyle get labelMediumGreenA700 =>
      theme.textTheme.labelMedium!.copyWith(color: appTheme.greenA700);
  static TextStyle get labelMediumPrimaryContainer => theme
      .textTheme
      .labelMedium!
      .copyWith(color: theme.colorScheme.primaryContainer);
  static TextStyle get titleLargeGray200 =>
      theme.textTheme.titleLarge!.copyWith(color: appTheme.gray200);
  static TextStyle get titleMediumManropeBlack900 =>
      theme.textTheme.titleMedium!.manrope.copyWith(
        color: appTheme.black900,
        fontSize: 16.fSize,
        fontWeight: FontWeight.w600,
      );
  static TextStyle get titleSmallBluegray600 =>
      theme.textTheme.titleSmall!.copyWith(color: appTheme.blueGray600);
}