import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rey_test_app/common/http/static_service.dart';
import 'package:rey_test_app/common/router/route_names.dart';
import 'package:rey_test_app/models/living_style_model.dart';

class SplashController extends GetxController {
  var list = <LivingStyleModel>[].obs;

  @override
  void onReady() {
    _loadData();
    super.onReady();
  }

  _loadData() async {
    try {
      //tripes
      final tripes = await StaticService().getTrips();
      list.addAll(tripes);
      list.addAll(tripes);
      list.addAll(tripes);
    } catch (e) {
      debugPrint('Error loading data: $e');
    }
  }

  void jumpLogin() {
    Get.toNamed(RouteNames.LOGIN);
  }
}
