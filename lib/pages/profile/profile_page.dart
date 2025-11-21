import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rey_test_app/common/const/dimens.dart';
import 'package:rey_test_app/common/const/gaps.dart';
import 'package:rey_test_app/common/extension/context_extension.dart';
import 'package:rey_test_app/common/extension/widget_extension.dart';
// import 'package:rey_test_app/common/theme/theme_color.dart';
import 'package:rey_test_app/pages/profile/profile_controller.dart';
import 'package:rey_test_app/r.dart';
// import 'package:rey_test_app/widgets/gradient_button.dart';

class ProfilePage extends StatelessWidget {
  final _controller = Get.put(ProfileController());
  ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _buildBody(context)),
      // floatingActionButton: Padding(
      //   padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp20, vertical: Dimens.gap_dp20),
      //   child: GradientButton(
      //     colors: [
      //       ThemeColor.purpleLightColor,
      //       ThemeColor.purpleColor
      //     ], title: "Log out",
      //     onTap: _controller.logout,
      //   ),
      // ),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  _buildBody(BuildContext context) {
    return CustomScrollView(
      slivers: [
        //header
        _buildHeader(context),

        //menu
        _buildMenus(context),
      ],
    );
  }

  _buildHeader(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Gaps.vGap20,
          //头像
          SizedBox(
            width: Dimens.gap_dp80,
            height: Dimens.gap_dp80,
            child: CircleAvatar(
              backgroundImage: AssetImage(R.assetsImagesAvatarAvatar4),
              radius: 40,
            ),
          ),

          //name
          Text(
            "Lucy Bond",
            style: TextStyle(
              color: context.customTheme?.primaryTextColor,
              fontWeight: FontWeight.bold,
              fontSize: Dimens.font_sp24,
            ),
          ),
          Text(
            "lucybond08@gmail.com",
            style: TextStyle(color: context.customTheme?.secondTextColor, fontSize: Dimens.font_sp16),
          ),
          Gaps.vGap20,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp20),
            child: Divider(height: 1, thickness: 0.5, color: Color(0xFFD6D6D6)),
          ),
          Gaps.vGap20,
        ],
      ),
    ).sliverToBox();
  }

  _buildMenus(BuildContext context) {
    return Obx(() {
      return SliverList.separated(
        itemCount: _controller.menus.length,
        itemBuilder: (context, index) {
          final item = _controller.menus[index];
          return ListTile(
            leading: Image.asset(item.icon),
            title: Text(
              item.name,
              style: TextStyle(color: context.customTheme?.primaryTextColor, fontSize: Dimens.font_sp16),
            ),
            trailing: Image.asset(R.assetsImagesIconArrow,width: Dimens.gap_dp20, height: Dimens.gap_dp20),
          );
        },
        separatorBuilder: (context, index) {
          if (index == _controller.menus.length - 2) {
            return SizedBox(
              height: 30,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp20),
                child: Divider(thickness: 0.5, color: Color(0xFFD6D6D6))),
            );
          }
          return SizedBox.shrink();
        },
      );
    });
  }
}
