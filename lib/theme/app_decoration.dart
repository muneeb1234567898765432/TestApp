import 'package:flutter/material.dart';
import '../core/app_export.dart';
class AppDecoration {
  // Fill decorations
  static BoxDecoration get fillBlack => BoxDecoration(color: appTheme.black900);
  static BoxDecoration get fillGray => BoxDecoration(color: appTheme.gray800);
  static BoxDecoration get fillSecondaryContainer =>
      BoxDecoration(color: theme.colorScheme.secondaryContainer);
  // Outline decorations
  static BoxDecoration get outline =>
      BoxDecoration(color: theme.colorScheme.secondaryContainer);
  static BoxDecoration get outlineGray => BoxDecoration(
    color: theme.colorScheme.secondaryContainer,
    border: Border(left: BorderSide(color: appTheme.gray200, width: 6.h)),
  );
  static BoxDecoration get outlineGray80001 => BoxDecoration(
    border: Border(top: BorderSide(color: appTheme.gray80001, width: 1.h)),
  );
  static BoxDecoration get outlinePrimaryContainer => BoxDecoration(
    color: theme.colorScheme.onPrimaryContainer,
    border: Border(
      top: BorderSide(color: theme.colorScheme.primaryContainer, width: 3.h),
    ),
  );
  static BoxDecoration get outlineTeal => BoxDecoration(
    color: theme.colorScheme.secondaryContainer,
    border: Border(left: BorderSide(color: appTheme.teal400, width: 6.h)),
  );
  static BoxDecoration get outlineTeal40001 => BoxDecoration(
    color: theme.colorScheme.onPrimaryContainer,
    border: Border(top: BorderSide(color: appTheme.teal40001, width: 3.h)),
  );
}
class BorderRadiusStyle {
  // Custom borders
  static BorderRadius get customBorderTL32 =>
      BorderRadius.vertical(top: Radius.circular(32.h));
  // Rounded borders
  static BorderRadius get roundedBorder3 => BorderRadius.circular(3.h);
  static BorderRadius get roundedBorder8 => BorderRadius.circular(8.h);
}