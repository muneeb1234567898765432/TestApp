import 'package:flutter/material.dart';
import '../core/app_export.dart';
LightCodeColors get appTheme => ThemeHelper().themeColor();
ThemeData get theme => ThemeHelper().themeData();
/// Helper class for managing themes and colors.
// ignore_for_file: must_be_immutable
class ThemeHelper {
  // The current app theme
  var _appTheme = PrefUtils().getThemeData();
  // A map of custom color themes supported by the app
  Map<String, LightCodeColors> _supportedCustomColor = {
    'lightCode': LightCodeColors(),
  };
  // A map of color schemes supported by the app
  Map<String, ColorScheme> _supportedColorScheme = {
    'lightCode': ColorSchemes.lightCodeColorScheme,
  };
  /// Changes the app theme to [_newTheme].
  void changeTheme(String _newTheme) {
    PrefUtils().setThemeData(_newTheme);
    Get.forceAppUpdate();
  }
  /// Returns the lightCode colors for the current theme.
  LightCodeColors _getThemeColors() {
    return _supportedCustomColor[_appTheme] ?? LightCodeColors();
  }
  /// Returns the current theme data.
  ThemeData _getThemeData() {
    var colorScheme =
        _supportedColorScheme[_appTheme] ?? ColorSchemes.lightCodeColorScheme;
    return ThemeData(
      visualDensity: VisualDensity.standard,
      colorScheme: colorScheme,
      textTheme: TextThemes.textTheme(colorScheme),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: appTheme.greenA70001.withValues(alpha: 0.17),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(3.h),
          ),
          elevation: 0,
          visualDensity: const VisualDensity(vertical: -4, horizontal: -4),
          padding: EdgeInsets.zero,
        ),
      ),
      dividerTheme: DividerThemeData(
        thickness: 1,
        space: 1,
        color: appTheme.blueGray900,
      ),
    );
  }
  /// Returns the lightCode colors for the current theme.
  LightCodeColors themeColor() => _getThemeColors();
  /// Returns the current theme data.
  ThemeData themeData() => _getThemeData();
}
/// Class containing the supported text theme styles.
class TextThemes {
  static TextTheme textTheme(ColorScheme colorScheme) => TextTheme(
    bodyLarge: TextStyle(
      color: appTheme.blueGray400,
      fontSize: 16.fSize,
      fontFamily: 'Mulish',
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      color: appTheme.blueGray60001,
      fontSize: 14.fSize,
      fontFamily: 'Mulish',
      fontWeight: FontWeight.w400,
    ),
    headlineLarge: TextStyle(
      color: appTheme.gray200,
      fontSize: 32.fSize,
      fontFamily: 'Mulish',
      fontWeight: FontWeight.w400,
    ),
    headlineMedium: TextStyle(
      color: colorScheme.primary,
      fontSize: 28.fSize,
      fontFamily: 'Mulish',
      fontWeight: FontWeight.w500,
    ),
    headlineSmall: TextStyle(
      color: appTheme.gray200,
      fontSize: 24.fSize,
      fontFamily: 'Mulish',
      fontWeight: FontWeight.w700,
    ),
    labelLarge: TextStyle(
      color: appTheme.gray200,
      fontSize: 12.fSize,
      fontFamily: 'Mulish',
      fontWeight: FontWeight.w700,
    ),
    labelMedium: TextStyle(
      color: colorScheme.errorContainer,
      fontSize: 10.fSize,
      fontFamily: 'Mulish',
      fontWeight: FontWeight.w600,
    ),
    titleLarge: TextStyle(
      color: appTheme.blueGray600,
      fontSize: 20.fSize,
      fontFamily: 'Mulish',
      fontWeight: FontWeight.w500,
    ),
    titleMedium: TextStyle(
      color: appTheme.gray200,
      fontSize: 18.fSize,
      fontFamily: 'Mulish',
      fontWeight: FontWeight.w700,
    ),
    titleSmall: TextStyle(
      color: appTheme.gray200,
      fontSize: 14.fSize,
      fontFamily: 'Mulish',
      fontWeight: FontWeight.w700,
    ),
  );
}
/// Class containing the supported color schemes.
class ColorSchemes {
  static final lightCodeColorScheme = ColorScheme.light(
    primary: Color(0XFFFFFFFF),
    primaryContainer: Color(0XFF4855DF),
    secondaryContainer: Color(0XFF18181C),
    errorContainer: Color(0XFF9BA3FF),
    onPrimary: Color(0XFF323232),
    onPrimaryContainer: Color(0XFF121212),
    onSecondaryContainer: Color(0XFF47B2FF),
  );
}
/// Class containing custom colors for a lightCode theme.
class LightCodeColors {
  // Black
  Color get black900 => Color(0XFF000000);
  // BlueGray
  Color get blueGray300 => Color(0XFFA1A5B7);
  Color get blueGray400 => Color(0XFF7A7C90);
  Color get blueGray40001 => Color(0XFF797C90);
  Color get blueGray600 => Color(0XFF5D607C);
  Color get blueGray60001 => Color(0XFF66667E);
  Color get blueGray900 => Color(0XFF272939);
  Color get blueGray90001 => Color(0XFF282A39);
  // DeepOrange
  Color get deepOrange100 => Color(0XFFF0CFC4);
  // Gray
  Color get gray200 => Color(0XFFEBEBEB);
  Color get gray50 => Color(0XFFFAFAFA);
  Color get gray800 => Color(0XFF3D3E46);
  Color get gray80001 => Color(0XFF3F3F3F);
  // Green
  Color get greenA700 => Color(0XFF1FB66E);
  Color get greenA70001 => Color(0XFF20B76F);
  // Orange
  Color get orange300 => Color(0XFFF3B642);
  // Pink
  Color get pink200 => Color(0XFFF28DB3);
  // Purple
  Color get purpleA200 => Color(0XFFC447FF);
  // Teal
  Color get teal400 => Color(0XFF32A9B6);
  Color get teal40001 => Color(0XFF18AA98);
  Color get teal50 => Color(0XFFE2F0ED);
  Color get tealA200 => Color(0XFF47FFF5);
  // White
  Color get whiteA700 => Color(0XFFFDFDFD);
}