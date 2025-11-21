import 'package:get/get.dart';
import 'package:rey_test_app/common/router/route_names.dart';
import 'package:rey_test_app/common/theme/theme_controller.dart';
import 'package:rey_test_app/common/utils/global.dart';
import 'package:rey_test_app/common/utils/static_data.dart';
import 'package:rey_test_app/pages/main/main_controller.dart';
import 'package:rey_test_app/pages/profile/menu_item.dart';

class ProfileController extends GetxController {
  var menus = <MenuItem>[].obs;

  @override
  void onInit() {
    _loadData();
    super.onInit();
  }

  _loadData() {
    var list = StaticData.menus.map((e) => MenuItem.fromJson(e)).toList();

    menus.assignAll(list);
  }

  void logout() {
    Get.delete<MainController>();
    Get.offAllNamed(RouteNames.SPLASH);
    GLOBAL.SP.clear();
    // ThemeController theme = Get.find();
    // theme.toggle();
  }
}
