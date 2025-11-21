import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rey_test_app/common/http/static_service.dart';
import 'package:rey_test_app/models/living_style_model.dart';

class HomeController extends GetxController {
  TextEditingController searchController = TextEditingController();

  RxList<LivingStyleModel> trips = <LivingStyleModel>[].obs;
  RxList<LivingStyleModel> livingStyles = <LivingStyleModel>[].obs;
  RxList<LivingStyleModel> experiences = <LivingStyleModel>[].obs;

  @override
  void onInit() {
    _loadData();
    super.onInit();
  }

  _loadData() async {
    final t1 = await StaticService().getTrips();
    trips.assignAll(t1);

    final t2 = await StaticService().getTrips();
    final r2 = List.of(t2)..shuffle();
    livingStyles.assignAll(r2);

    final t3 = await StaticService().getTrips();
    final r3 = List.of(t3)..shuffle();
    experiences.assignAll(r3);
  }
}
