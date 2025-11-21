import 'package:flutter/material.dart';
import 'package:rey_test_app/common/theme/custom_theme_extension.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

extension ContextThemeExtension on BuildContext {

  //自定义主题
  CustomThemeExtension? get customTheme {
    return Theme.of(this).extension<CustomThemeExtension>();
  }

  //多语言
  AppLocalizations get local {
    return AppLocalizations.of(this)!;
  }
}
