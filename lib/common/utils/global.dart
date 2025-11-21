import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GLOBAL {
  GLOBAL._();

  //全局navigatorState
  static late GlobalKey<NavigatorState> NAV;

  //本地持久化
  static late SharedPreferences SP;

  //网络情况
  static late bool NETWORK;

  //user token
  static String? USERTOKEN;
}
