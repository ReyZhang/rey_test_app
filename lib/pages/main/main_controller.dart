import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:rey_test_app/common/utils/static_data.dart';
import 'package:rey_test_app/pages/main/tab_item.dart';

class MainController extends GetxController {
  //tab items
  List<TabItem> tabItems = StaticData.tabItem;

  //page controller
  final pageController = PageController();

  //tab index
  final _currentIndex = 0.obs;
  int get currentIndex => _currentIndex.value;
  set currentIndex(int value) => _currentIndex.value = value;


  //切换页面
  void switchPage(int index) {
    currentIndex = index;

    pageController.jumpToPage(index);
  }
}
