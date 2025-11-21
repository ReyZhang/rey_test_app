import 'package:get/route_manager.dart';
import 'package:rey_test_app/common/router/route_names.dart';
import 'package:rey_test_app/pages/login/login_page.dart';
import 'package:rey_test_app/pages/main/main_page.dart';
import 'package:rey_test_app/pages/splash/splash_page.dart';

class RoutePages {
  RoutePages._();


  //路由表
  static List<GetPage> pages = [

    //splash
    GetPage(name: RouteNames.SPLASH, page: ()=> SplashPage()),

    //login
    GetPage(name: RouteNames.LOGIN, page: () => LoginPage()),

    //main
    GetPage(name: RouteNames.MAIN, page: ()=> MainPage()),
  ];
}
