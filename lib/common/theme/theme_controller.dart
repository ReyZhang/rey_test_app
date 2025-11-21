import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rey_test_app/common/theme/app_theme.dart';
import 'package:rey_test_app/common/utils/global.dart';

class ThemeController extends GetxController {
  final String _key = 'isDarkMode'; // 存储 key

  final _isDark = false.obs;
  bool get isDark {
    _isDark.value = GLOBAL.SP.getBool(_key) ?? false;
    return _isDark.value;
  }

  set isDark(bool value) {
    _isDark.value = value;
    GLOBAL.SP.setBool(_key, _isDark.value);
  }

  /// 当前主题数据
  ThemeData get theme =>
      isDark ? AppTheme.darkTheme : AppTheme.lightTheme;

  /// 主题模式（用于 GetMaterialApp 的 themeMode）
  ThemeMode get themeMode => isDark ? ThemeMode.dark : ThemeMode.light;

  /// 切换主题
  void toggle() {
    bool value = isDark;
    debugPrint('current theme ${value.toString()}');
    isDark = !isDark;

    Get.changeTheme(theme); // 立即生效
  }

  /// 启动时读取本地偏好（main 中调用一次）
  Future<void> initTheme() async {

  }
}
