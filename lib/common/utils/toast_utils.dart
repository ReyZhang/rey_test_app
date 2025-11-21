import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';
import 'package:rey_test_app/common/const/dimens.dart';
import 'package:rey_test_app/common/const/gaps.dart';

class ToastUtils {
  ToastUtils._();

  //只显示文本提示
  static void show(String? msg, {int duration = 2000}) {
    if (msg == null) {
      return;
    }
    showToast(
      msg,
      duration: Duration(milliseconds: duration),
      dismissOtherToast: true
    );
  }

  static void cancelToast() {
    dismissAllToast();
  }


  //显示加载框
  static void showLoadingToast(String? message) {
    showToastWidget(
      buildLoadingWidget(message ?? "加载中..."),
      duration: Duration(seconds: 30),
      position: ToastPosition.center,
      dismissOtherToast: true,
    );
  }

  //构建加载框布局
  static Widget buildLoadingWidget(String message) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp20, vertical: Dimens.gap_dp10),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
          Gaps.hGap15,
          Text(
            message,
            style: TextStyle(color: Colors.white, fontSize: Dimens.font_sp16),
          ),
        ],
      ),
    );
  }

}
