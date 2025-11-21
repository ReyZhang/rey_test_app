import 'package:flutter/material.dart';
import 'package:rey_test_app/common/theme/custom_theme_extension.dart';
import 'package:rey_test_app/common/theme/theme_color.dart';

class AppTheme  {

  static ThemeData lightTheme = ThemeData.light().copyWith(
    scaffoldBackgroundColor: ThemeColor.appBgColor,
    splashColor: Colors.transparent, // 点击时的高亮效果设置为透明
    highlightColor: Colors.transparent, // 长按时的扩散效果设置为透明
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.white
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent
    ),
    colorScheme: ColorScheme.light(
      primary: ThemeColor.primaryColor,
      
    ),
    extensions: <ThemeExtension<dynamic>> [
      CustomThemeExtension(
        primaryTextColor: ThemeColor.textColor,
        secondTextColor: ThemeColor.grayTextColor,
        homeBgColor: ThemeColor.searchFillColor,
        searchFillColor: ThemeColor.searchFillColor,
      )
    ]
  );

  static ThemeData darkTheme = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: ThemeColor.buttonBgColor,
    splashColor: Colors.transparent, // 点击时的高亮效果设置为透明
    highlightColor: Colors.transparent, // 长按时的扩散效果设置为透明
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: ThemeColor.buttonBgColor,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent
    ),
    colorScheme: ColorScheme.dark(
      primary: ThemeColor.primaryColor,

    ),
    extensions: <ThemeExtension<dynamic>> [
      CustomThemeExtension(
        primaryTextColor: Colors.white,
        secondTextColor: ThemeColor.grayTextColor,
        homeBgColor: ThemeColor.buttonBgColor,
        searchFillColor: ThemeColor.buttonBgColor,
      )
    ]
  );

}
