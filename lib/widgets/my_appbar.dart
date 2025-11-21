import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rey_test_app/r.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  //
  final String? navTitle;

  //
  final Color? titleColor;

  //
  final bool showBack;

  //
  final VoidCallback? onBack;

  //
  final List<Widget>? actions;

  const MyAppBar({
    super.key,
    this.navTitle,
    this.titleColor,
    this.showBack = true,
    this.actions,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    Widget backWidget = InkWell(
      onTap: onBack ?? Get.back,
      child: Container(
          width: 56,          // 撑满 AppBar 留给 leading 的区域
          height: 56,
          alignment: Alignment.center,
          child: Image.asset(
            R.assetsImagesIconBack,
            width: 20,       // 真正图标的尺寸，随便调
            height: 20,
            fit: BoxFit.contain,
          ),
        ),
    );

    return AppBar(
      title: Text(navTitle ?? "", style: TextStyle(color: titleColor)),
      leading: showBack ? backWidget : null,
      actions: actions,
    );
  }
  
  @override
  Size get preferredSize => const Size.fromHeight(48.0);
}
