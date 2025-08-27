import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/duration_constants.dart';
import 'app_colors.dart';
import 'app_font_size.dart';
import 'app_geometry.dart';

class AppTheme {
  static TextStyle w700({required double fontSize, Color? color}) =>
      GoogleFonts.dmSans(
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        color: color,
      );

  static TextStyle w600({required double fontSize, Color? color}) =>
      GoogleFonts.dmSans(
        fontSize: fontSize,
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle w500({required double fontSize, Color? color}) =>
      GoogleFonts.dmSans(
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
        color: color,
      );

  static TextStyle _w400({required double fontSize, Color? color}) =>
      GoogleFonts.dmSans(
        fontSize: fontSize,
        fontWeight: FontWeight.w400,
        color: color,
      );

  static TextTheme _textTheme({required Color color}) => TextTheme(
    // displayLarge: _w400(fontSize: 24, color: color),
    // displayMedium: _w400(fontSize: 22, color: color),
    // displaySmall: _w500(fontSize: 16, color: color),
    headlineLarge: w600(fontSize: AppSize.size18, color: color),
    headlineMedium: w700(fontSize: AppSize.size24, color: color),
    headlineSmall: _w400(fontSize: AppSize.size24, color: color),
    titleLarge: _w400(fontSize: AppSize.size22, color: color),
    titleMedium: w500(fontSize: AppSize.size16, color: color),
    titleSmall: w500(fontSize: AppSize.size14, color: color),
    bodyLarge: _w400(fontSize: AppSize.size16, color: color),
    bodyMedium: _w400(fontSize: AppSize.size14, color: color),
    bodySmall: _w400(fontSize: AppSize.size12, color: color),
    labelLarge: w700(fontSize: AppSize.size14, color: color),
    labelMedium: w500(fontSize: AppSize.size12, color: color),
    labelSmall: w500(fontSize: AppSize.size11, color: color),
  );

  static TabBarThemeData _tabBarTheme({
    required Color color,
  }) => TabBarThemeData(
    indicator: BoxDecoration(color: color, borderRadius: AppBorderRadius.a10),
    indicatorSize: TabBarIndicatorSize.tab,
    tabAlignment: TabAlignment.start,
    dividerHeight: 0,
    labelStyle: w600(fontSize: AppSize.size14, color: AppColors.white),
    unselectedLabelStyle: w600(fontSize: AppSize.size14, color: AppColors.blue),
  );

  static CardThemeData _cardTheme() => const CardThemeData(
    elevation: 2,
    margin: EdgeInsets.zero,
    shape: RoundedRectangleBorder(borderRadius: AppBorderRadius.a5),
  );

  static TooltipThemeData _toolTipTheme({required Color color}) =>
      TooltipThemeData(
        textStyle: w500(fontSize: 16, color: color),
        triggerMode: TooltipTriggerMode.tap,
        margin: AppEdgeInsets.a20,
        padding: AppEdgeInsets.a10,
      );

  static AppBarTheme _appBarTheme() => AppBarTheme(
    centerTitle: true,
    iconTheme: IconThemeData(size: AppSize.size24, color: AppColors.black),
    titleTextStyle: w700(fontSize: AppSize.size24, color: AppColors.black),
  );

  static ListTileThemeData _listTileTheme() => const ListTileThemeData(
    dense: true,
    contentPadding: EdgeInsets.zero,
    visualDensity: VisualDensity(horizontal: -4, vertical: -4),
  );

  static InputBorder _outlineInputBorder({required Color borderColor}) =>
      OutlineInputBorder(
        borderRadius: AppBorderRadius.a10,
        borderSide: BorderSide(color: borderColor),
      );

  static InputDecorationTheme _inputDecorationTheme({
    required Color fillColor,
    required Color borderColor,
  }) {
    return InputDecorationTheme(
      filled: true,
      fillColor: fillColor,
      labelStyle: _w400(fontSize: AppSize.size16, color: borderColor),
      hintStyle: _w400(fontSize: AppSize.size16, color: AppColors.grey),
      contentPadding: AppEdgeInsets.a10,
      focusedBorder: _outlineInputBorder(borderColor: borderColor),
      disabledBorder: _outlineInputBorder(borderColor: AppColors.lightGrey),
      enabledBorder: _outlineInputBorder(borderColor: borderColor),
      errorBorder: _outlineInputBorder(borderColor: AppColors.red),
      focusedErrorBorder: _outlineInputBorder(borderColor: AppColors.red),
    );
  }

  static TextSelectionThemeData _textSelectionThemeData() =>
      const TextSelectionThemeData(cursorColor: AppColors.black);

  static IconThemeData _iconThemeData({required Color color}) =>
      IconThemeData(size: AppSize.size24, color: color);

  static ExpansionTileThemeData _expansionTileThemeData() =>
      const ExpansionTileThemeData(
        collapsedShape: RoundedRectangleBorder(
          borderRadius: AppBorderRadius.a20,
        ),
        shape: RoundedRectangleBorder(borderRadius: AppBorderRadius.a20),
        iconColor: AppColors.black,
        backgroundColor: AppColors.white,
        collapsedBackgroundColor: AppColors.white,
        expansionAnimationStyle: AnimationStyle(
          duration: DurationConstants.ms400,
        ),
        tilePadding: AppEdgeInsets.v5h10,
      );

  static ElevatedButtonThemeData _elevatedButtonThemeData() =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 2,
          backgroundColor: AppColors.blue,
          foregroundColor: AppColors.white,
          textStyle: w600(fontSize: AppSize.size16),
          shape: const RoundedRectangleBorder(
            borderRadius: AppBorderRadius.a10,
          ),
        ),
      );

  static FloatingActionButtonThemeData _floatingActionButtonThemeData() =>
      const FloatingActionButtonThemeData(
        backgroundColor: AppColors.blue,
        foregroundColor: AppColors.white,
        elevation: 2,
      );

  static TextButtonThemeData _textButtonThemeData() => TextButtonThemeData(
    style: TextButton.styleFrom(
      padding: EdgeInsets.zero,
      foregroundColor: AppColors.black,
      textStyle: w600(fontSize: AppSize.size14),
    ),
  );

  static SliderThemeData _sliderThemeData() => SliderThemeData(
    activeTrackColor: AppColors.blue,
    inactiveTrackColor: AppColors.lightGrey,
    thumbColor: AppColors.blue,
    overlayColor: AppColors.blue.withValues(alpha: 0.2),
    overlayShape: SliderComponentShape.noThumb,
  );

  static BadgeThemeData _badgeThemeData({required Color backgroundColor}) =>
      BadgeThemeData(
        textStyle: w500(fontSize: AppSize.size10),
        backgroundColor: backgroundColor,
      );

  /// Light Theme
  static ThemeData get lightTheme => ThemeData(
    appBarTheme: _appBarTheme(),
    badgeTheme: _badgeThemeData(backgroundColor: AppColors.blue),
    cardTheme: _cardTheme(),
    colorScheme: const ColorScheme.light(primary: AppColors.lightBlue),
    dividerColor: AppColors.lightGrey,
    elevatedButtonTheme: _elevatedButtonThemeData(),
    expansionTileTheme: _expansionTileThemeData(),
    floatingActionButtonTheme: _floatingActionButtonThemeData(),
    iconTheme: _iconThemeData(color: AppColors.black),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        padding: EdgeInsets.zero,
        visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
        iconSize: AppSize.size24,
        tapTargetSize: MaterialTapTargetSize.padded,
      ),
    ),
    inputDecorationTheme: _inputDecorationTheme(
      fillColor: AppColors.transparent,
      borderColor: AppColors.transparent,
    ),
    listTileTheme: _listTileTheme(),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.orange,
    ),
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundColor,
    sliderTheme: _sliderThemeData(),
    tabBarTheme: _tabBarTheme(color: AppColors.blue),
    textButtonTheme: _textButtonThemeData(),
    textSelectionTheme: _textSelectionThemeData(),
    textTheme: _textTheme(color: AppColors.black),
    tooltipTheme: _toolTipTheme(color: AppColors.white),
  );

  /// Dark Theme
  // static ThemeData get darkTheme => ThemeData(
  //       scaffoldBackgroundColor: AppColors.black,
  //       colorScheme: const ColorScheme.dark(primary: AppColors.white),
  //       progressIndicatorTheme:
  //           const ProgressIndicatorThemeData(color: AppColors.white),
  //       tabBarTheme: _tabBarTheme(color: AppColors.blue),
  //       tooltipTheme: _toolTipTheme(color: AppColors.white),
  //       radioTheme: _radioTheme(color: AppColors.white),
  //       cardTheme: _cardTheme(),
  //       listTileTheme: _listTileTheme(),
  //       iconTheme: _iconThemeData(color: AppColors.white),
  //       appBarTheme: _appBarTheme(),
  //       dividerColor: AppColors.lightGrey,
  //       inputDecorationTheme: _inputDecorationTheme(
  //         fillColor: AppColors.black,
  //         borderColor: AppColors.white,
  //       ),
  //       badgeTheme: _badgeThemeData(backgroundColor: AppColors.blue),
  //       expansionTileTheme: _expansionTileThemeData(),
  //       textTheme: _textTheme(color: AppColors.white),
  //     );
}
