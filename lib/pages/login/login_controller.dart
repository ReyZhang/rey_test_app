import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:rey_test_app/common/const/constants.dart';
import 'package:rey_test_app/common/router/route_names.dart';
import 'package:rey_test_app/common/utils/global.dart';
import 'package:rey_test_app/common/utils/toast_utils.dart';

class LoginController extends GetxController {
  TextEditingController userController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  //login action
  void Login() async {
    final username = userController.text;
    final pwd = passwordController.text;

    if (username.isEmpty) {
      ToastUtils.show("Please enter username");
      return;
    }

    if (pwd.isEmpty) {
      ToastUtils.show("Please enter password");
      return;
    }

    ToastUtils.showLoadingToast("loading");

    await Future.delayed(const Duration(seconds: 2));
    GLOBAL.SP.setString(Constants.spToken, "reyzhang");
    ToastUtils.cancelToast();
    //jump to main
    Get.offAllNamed(RouteNames.MAIN);
  }
}
