import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rey_test_app/common/utils/static_data.dart';
import 'package:rey_test_app/models/message_model.dart';

class ChatController extends GetxController {
  TextEditingController searchController = TextEditingController();

  var messages = <MessageModel>[].obs;

  @override
  void onInit() {
    _loadData();
    super.onInit();
  }

  _loadData() {
    var list =
        StaticData.messages.map((e) => MessageModel.fromJson(e)).toList();
    messages.assignAll(list);
    
  }
}
