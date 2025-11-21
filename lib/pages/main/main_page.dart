import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rey_test_app/common/const/dimens.dart';
import 'package:rey_test_app/pages/chat/chat_page.dart';
import 'package:rey_test_app/pages/home/home_page.dart';
import 'package:rey_test_app/pages/main/main_controller.dart';
import 'package:rey_test_app/pages/profile/profile_page.dart';


class MainPage extends StatelessWidget {
  final _controller = Get.put(MainController());
  MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(), 
      bottomNavigationBar: _buildTabbar()
    );
  }

  _buildBody() {
    return PageView(
      controller: _controller.pageController,
      physics: const NeverScrollableScrollPhysics(), // ← 禁用滑动
      children: [
        HomePage(),
        HomePage(),
        ChatPage(),
        ChatPage(),
        ProfilePage(),
      ],
    );
  }

  _buildTabbar() {
    return Obx(() {
      return BottomNavigationBar(
        currentIndex: _controller.currentIndex,
        selectedItemColor: Color(0xFF6246EA),
        unselectedItemColor:Color(0xFF7D7F88),
        enableFeedback: false,
        selectedLabelStyle: TextStyle(fontSize: Dimens.font_sp12,fontWeight: FontWeight.w500),
        unselectedLabelStyle: TextStyle(fontSize: Dimens.font_sp12, fontWeight: FontWeight.w500),
        type: BottomNavigationBarType.fixed, //important
        items:
            _controller.tabItems.map((e) {
              return BottomNavigationBarItem(
                label: e.title,
                icon: e.icon!,
                activeIcon: e.activeIcon!,
              );
            }).toList(),
        onTap: (value) {
          _controller.switchPage(value);
        },
      );
    });
  }
}
