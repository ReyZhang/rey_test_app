import 'package:flutter/material.dart';

class CustomThemeExtension extends ThemeExtension<CustomThemeExtension> {
  //
  final Color? primaryTextColor;

  //
  final Color? secondTextColor;

  //
  final Color? homeBgColor;

  //
  final Color? searchFillColor;

  CustomThemeExtension({
    this.primaryTextColor,
    this.secondTextColor,
    this.homeBgColor,
    this.searchFillColor,
  });

  @override
  ThemeExtension<CustomThemeExtension> copyWith({
    Color? primaryTextColor,
    Color? secondTextColor,
    Color? homeBgColor,
    Color? searchFillColor,
  }) {
    return CustomThemeExtension(
      primaryTextColor: primaryTextColor,
      secondTextColor: secondTextColor,
      homeBgColor: homeBgColor,
      searchFillColor: searchFillColor,
    );
  }

  @override
  ThemeExtension<CustomThemeExtension> lerp(
    covariant ThemeExtension<CustomThemeExtension>? other,
    double t,
  ) {
    if (other is! CustomThemeExtension) return this;
    return CustomThemeExtension(
      primaryTextColor: Color.lerp(primaryTextColor, other.primaryTextColor, t),
      secondTextColor: Color.lerp(secondTextColor, other.secondTextColor, t),
      homeBgColor: Color.lerp(homeBgColor, other.homeBgColor, t),
      searchFillColor: Color.lerp(searchFillColor, other.searchFillColor, t),
    );
  }
}
