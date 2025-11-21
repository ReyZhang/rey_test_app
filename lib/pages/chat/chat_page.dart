import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rey_test_app/common/const/dimens.dart';
import 'package:rey_test_app/common/const/gaps.dart';
import 'package:rey_test_app/common/extension/context_extension.dart';
import 'package:rey_test_app/common/theme/theme_color.dart';
import 'package:rey_test_app/models/message_model.dart';
import 'package:rey_test_app/pages/chat/chat_controller.dart';
import 'package:rey_test_app/r.dart';
import 'package:rey_test_app/widgets/my_search_bar.dart';

class ChatPage extends StatelessWidget {
  final _controller = Get.put(ChatController());
  ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: _buildBody(context)));
  }

  _buildBody(BuildContext context) {
    return Column(
      children: [
        //search
        Container(
          padding: EdgeInsets.only(bottom: Dimens.gap_dp20, left: Dimens.gap_dp15, right: Dimens.gap_dp15),
          child: MySearchBar(
            controller: _controller.searchController,
            hint: context.local.chatSearch,
            height: 40,
            prefix: Image.asset(
              R.assetsImagesIconSearch,
              width: 22,
              height: 22,
            ),
          ),
        ),

        //list
        Expanded(child: _buildChatList()),
      ],
    );
  }

  _buildChatList() {
    return Obx(() {
      return ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp15, vertical: Dimens.gap_dp10),
        itemCount: _controller.messages.length,
        itemBuilder: (context, index) {
          final message = _controller.messages[index];
          return _buildMessageCell(context, message);
        },
      );
    });
  }

  //单条记录
  _buildMessageCell(BuildContext context, MessageModel message) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Dimens.gap_dp15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          //avatar
          SizedBox(
            width: 52,
            height: 52,
            child: CircleAvatar(
              backgroundImage: AssetImage(message.avatar),
              radius: 52,
            ),
          ),
          Gaps.hGap10,
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //top
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //name
                    Text(
                      message.name,
                      style: TextStyle(
                        color: context.customTheme?.primaryTextColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    //time
                    Text(
                      message.createtime,
                      style: TextStyle(
                        color: context.customTheme?.secondTextColor,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                //bottom
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //message
                    Text(
                      message.message,
                      style: TextStyle(
                        color: context.customTheme?.secondTextColor,
                        fontSize: 12,
                      ),
                    ),
                    if (message.unread > 0) ...[
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          // color: Color(0xFF6246EA),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              ThemeColor.purpleLightColor,
                              ThemeColor.purpleColor,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          textAlign: TextAlign.center,
                          message.unread.toString(),
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                    if (message.checkCount > 0) ...[
                      Image.asset(
                        message.checkCount == 1 ? R.assetsImagesIconRight : R.assetsImagesIconDouble,
                        width: 20,
                        height: 20, 
                      )
                    ]
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
