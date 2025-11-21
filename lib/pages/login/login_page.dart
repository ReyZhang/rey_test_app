import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rey_test_app/common/const/dimens.dart';
import 'package:rey_test_app/common/const/gaps.dart';
import 'package:rey_test_app/common/extension/context_extension.dart';
import 'package:rey_test_app/common/theme/theme_color.dart';
import 'package:rey_test_app/common/utils/global.dart';
import 'package:rey_test_app/pages/login/login_controller.dart';
import 'package:rey_test_app/r.dart';
import 'package:rey_test_app/widgets/gradient_button.dart';
import 'package:rey_test_app/widgets/input_textfield.dart';
import 'package:rey_test_app/widgets/my_appbar.dart';
import 'package:rey_test_app/widgets/sign_in_button.dart';

class LoginPage extends StatelessWidget {
  final _controller = Get.put(LoginController());
  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(showBack: true),
      body: _buildBody(context),
      floatingActionButton: _buildFloatButton(context),
      floatingActionButtonLocation: CustomFloatingActionButtonLocation(),
    );
  }

  _buildBody(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp20,vertical: Dimens.gap_dp20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          //welcome
          ..._buildWelcome(context),
           Gaps.vGap30,
          //form
          _buildForm(context),

          //split
          _buildSplit(),
        ],
      ),
    );
  }

  //welcome text
  _buildWelcome(BuildContext context) {
    return [
      Text(
        context.local.loginTitle,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: Dimens.font_sp24,
          color: context.customTheme?.primaryTextColor,
        ),
      ),
      Gaps.vGap10,
      Text(
        context.local.loginContent,
        style: TextStyle(
          fontWeight: FontWeight.normal,
          fontSize: Dimens.font_sp14,
          color: context.customTheme?.secondTextColor,
        ),
      ),
    ];
  }

  //form
  _buildForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.local.loginUsername,
          style: TextStyle(fontSize: Dimens.font_sp14, color: context.customTheme?.primaryTextColor),
        ),
        Gaps.vGap5,
        InputTextfield(
          controller: _controller.userController,
          icon: AssetImage(R.assetsImagesIconUser),
        ),
        Gaps.vGap10,
        Text(
          context.local.loginPassword,
          style: TextStyle(fontSize: Dimens.font_sp14, color: context.customTheme?.primaryTextColor),
        ),
        Gaps.vGap5,
        InputTextfield(
          controller: _controller.passwordController,
          icon: AssetImage(R.assetsImagesIconKey),
          obscureText: true,
        ),
        Gaps.vGap30,
        //login
        GradientButton(
          colors: [
            ThemeColor.purpleLightColor,
            ThemeColor.purpleColor
          ],
          title: context.local.login,
          onTap: _controller.Login,
        ),
        // Gaps.vGap5,
        TextButton(
          onPressed: () {},
          child: Center(
            child: Text(
              context.local.loginForgetPwd,
              style: TextStyle(color: context.customTheme?.secondTextColor),
            ),
          ),
        ),
        Gaps.vGap30,
      ],
    );
  }

  //split
  _buildSplit() {
    return SizedBox(
      height: 20,
      child: Stack(
        children: [
          Center(
            child: Divider(color: Color(0xFFEBE8F6), height: 1, thickness: 1),
          ),
          Center(
            child: Container(
              alignment: Alignment.center,
              width: 47,
              height: 26,
              decoration: BoxDecoration(
                color: Color(0xFFF3F0FF),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Text("OR"),
            ),
          ),
        ],
      ),
    );
  }

  //sign
  _buildFloatButton(BuildContext context) {
    return Column(children: [
        SignInButton(title: context.local.signInApple,
          titleColor: Colors.white,
          backgroudColor: ThemeColor.buttonBgColor,
          leading: Image.asset(R.assetsImagesIconApple,
            width: Dimens.gap_dp24,
            height: Dimens.gap_dp24,
          ),
        ),
        Gaps.vGap10,
        SignInButton(title: context.local.signInGoogle,
          titleColor: context.customTheme?.primaryTextColor,
          borderColor: Color(0xFFE2E8F0),
          leading: Image.asset(R.assetsImagesIconGoogle,
            width: Dimens.gap_dp24,
            height: Dimens.gap_dp24,
          ),
        )
      ],
    );
  }
}



class CustomFloatingActionButtonLocation extends FloatingActionButtonLocation {
  double bottomSafeMarginHeight =  MediaQuery.of(GLOBAL.NAV.currentContext!).padding.bottom;
  
  @override
  Offset getOffset(ScaffoldPrelayoutGeometry scaffoldGeometry) {
    // 自定义按钮的 x 和 y 坐标
    double x = 20; // 水平方向居中
    double y = scaffoldGeometry.scaffoldSize.height - 50 * 3 -10 - bottomSafeMarginHeight; // 距离底部 100 个单位
    return Offset(x, y);
  }
}