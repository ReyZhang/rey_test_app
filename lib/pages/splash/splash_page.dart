import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rey_test_app/common/const/dimens.dart';
import 'package:rey_test_app/common/const/gaps.dart';
import 'package:rey_test_app/common/extension/context_extension.dart';
import 'package:rey_test_app/common/theme/theme_color.dart';
import 'package:rey_test_app/pages/splash/splash_controller.dart';
import 'package:rey_test_app/widgets/gradient_button.dart';
import 'package:waterfall_flow/waterfall_flow.dart';

class SplashPage extends StatelessWidget {
  SplashPage({super.key});

  final _controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _buildBody(context));
  }

  Widget _buildBody(BuildContext context) {
    return Stack(children: [_buildGridView(context), _buildSignView(context)]);
  }

  //瀑布流
  Widget _buildGridView(BuildContext context) {
    return Obx(() {
      return WaterfallFlow.builder(
        padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp15, vertical: Dimens.gap_dp20),
        gridDelegate:
            const SliverWaterfallFlowDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, // 列数
              crossAxisSpacing: 8, // 列间距
              mainAxisSpacing: 8, // 行间距
            ),
        itemCount: _controller.list.length,
        itemBuilder: (_, i) {
          final height = 100 + (i % 5) * 30.0; // 动态高
          final item = _controller.list[i];
          return Container(
            height: height,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: AssetImage(item.image),
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      );
    });
  }

  //登录，注册
  Widget _buildSignView(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Positioned.fill(
      bottom: 0,
      top: height / 3,
      child: SafeArea(
        child: LayoutBuilder(
          builder: (context, constrain) {
            return Column(
              children: [
                Container(
                  width: constrain.maxWidth,
                  height: constrain.maxHeight / 3,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.white.withAlpha(0), Colors.white],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp20),
                  color: Colors.white,
                  height: constrain.maxHeight / 3 * 2,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [..._buildContent(context)],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  _buildContent(BuildContext context) {
    List<Widget> widgets = <Widget>[];
    //
    widgets.add(
      Text(
        context.local.welcomeTitle,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: context.customTheme?.primaryTextColor,
          fontWeight: FontWeight.bold,
          fontSize: Dimens.font_sp24,
        ),
      ),
    );
    widgets.add(Gaps.vGap10);
    //
    widgets.add(
      Text(
        context.local.welcomeContent,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: context.customTheme?.secondTextColor,
          fontWeight: FontWeight.w400,
          fontSize: 16.sp,
        ),
      ),
    );

    widgets.add(Gaps.vGap20);
    //
    widgets.add(
      GradientButton(colors: [
        ThemeColor.purpleLightColor,
        ThemeColor.purpleColor
      ], title: context.local.login, onTap: _controller.jumpLogin,)
    );
    widgets.add(Gaps.vGap20);

    //
    widgets.add(
      GradientButton(colors: [Colors.white], 
      title: context.local.signUp, 
      titleStyle: TextStyle(color: Color(0xFF475569), fontSize: 16, fontWeight: FontWeight.w500), 
      borderColor: Color(0xFFE3E3E7),
      onTap: _controller.jumpLogin)
    );
    return widgets;
  }
}
