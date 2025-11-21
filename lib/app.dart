import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';
import 'package:rey_test_app/common/router/route_observer.dart';
import 'package:rey_test_app/common/router/route_pages.dart';
import 'package:rey_test_app/common/theme/app_theme.dart';
import 'package:rey_test_app/common/theme/theme_controller.dart';
import 'package:rey_test_app/common/utils/global.dart';
import 'package:rey_test_app/pages/main/main_page.dart';
import 'package:rey_test_app/pages/splash/splash_page.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

Size get designSize {
  final firstView = WidgetsBinding.instance.platformDispatcher.views.first;
  // 逻辑短边
  final logicalShortestSide =
      firstView.physicalSize.shortestSide / firstView.devicePixelRatio;
  // 逻辑长边
  final logicalLongestSide =
      firstView.physicalSize.longestSide / firstView.devicePixelRatio;
  // 缩放比例 designSize越小，元素越大
  const scaleFactor = 0.95;
  // 缩放后的逻辑短边和长边
  return Size(
    logicalShortestSide * scaleFactor,
    logicalLongestSide * scaleFactor,
  );
}

// ignore: must_be_immutable
class MyApp extends StatelessWidget {
  MyApp({super.key});

  final page = GLOBAL.USERTOKEN != null ? MainPage() : SplashPage();
  ThemeController themeCtrl = Get.find();
  @override
  Widget build(BuildContext context) {
    Widget app = Obx(() => GetMaterialApp(
          title: 'Rey test Flutter App',
          debugShowCheckedModeBanner: false,
          navigatorKey: GLOBAL.NAV,
          navigatorObservers: [MyRouteObserver()],
          builder: (context, child) {
            //安卓物理后退键
            Widget pop = PopScope(
              canPop: true,
              onPopInvokedWithResult: (didPop, result) {
                if (!didPop) {
                  FocusScope.of(context).unfocus(); // 关闭键盘
                }
              },
              child: child!,
            );

            //全局手势，空白区域点击事件
            child = GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                FocusManager.instance.primaryFocus?.unfocus(); // 收起键盘
              },
              child: pop,
            );

            //保证文字大小不受手机系统设置影响
            return MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.noScaling),
              child: child,
            );
          },
          getPages: RoutePages.pages,
          home: page,
          theme: AppTheme.lightTheme,
          themeMode: themeCtrl.themeMode,
          darkTheme: AppTheme.darkTheme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale("en"),
        ));

    Widget toast = OKToast(
      backgroundColor: Colors.black,
      textPadding: const EdgeInsets.all(15),
      textStyle: TextStyle(fontSize: 20, color: Colors.white),
      child: app,
    );

    return ScreenUtilInit(
      designSize: designSize,
      builder: (context, child) => toast,
    );
  }
}
