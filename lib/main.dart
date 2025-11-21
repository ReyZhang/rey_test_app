import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rey_test_app/app.dart';
import 'package:rey_test_app/common/const/constants.dart';
import 'package:rey_test_app/common/http/api_service.dart';
import 'package:rey_test_app/common/http/dio_instance.dart';
import 'package:rey_test_app/common/theme/theme_controller.dart';
import 'package:rey_test_app/common/utils/global.dart';
import 'package:rey_test_app/pages/home/home_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

Future<void> main() async {
  await _intialize();
  runApp(MyApp());
}

_intialize() async {
  WidgetsFlutterBinding.ensureInitialized();

  await ScreenUtil.ensureScreenSize();

  //初始化网络库
  await DioInstance.instance.initDio(baseUrl: Constants.baseUrl);

  /// 透明状态栏
  if (Platform.isAndroid) {
    SystemUiOverlayStyle systemUiOverlayStyle = const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Color(0xFF000000),
      systemNavigationBarDividerColor: null,
      systemNavigationBarIconBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    );
    SystemChrome.setSystemUIOverlayStyle(systemUiOverlayStyle);
  }

  /// 强制竖屏
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  //初始化全局数据
  GLOBAL.NAV = GlobalKey();
  //持久化
  GLOBAL.SP = await SharedPreferences.getInstance();
  //检查网络
  final connectivityResult = await Connectivity().checkConnectivity();
  GLOBAL.NETWORK = !connectivityResult.contains(ConnectivityResult.none);

  //用户 user token获取
  GLOBAL.USERTOKEN = await ApiServiceImpl().getUserToken();

  Get.put(HomeController());

  //主题
  final ThemeController c = Get.put(ThemeController());
  await c.initTheme();

  // c.toggle();
}
