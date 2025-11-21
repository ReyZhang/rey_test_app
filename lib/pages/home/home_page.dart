import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rey_test_app/common/const/dimens.dart';
import 'package:rey_test_app/common/const/gaps.dart';
import 'package:rey_test_app/common/extension/context_extension.dart';
import 'package:rey_test_app/pages/home/home_controller.dart';
import 'package:rey_test_app/r.dart';
import 'package:rey_test_app/widgets/my_search_bar.dart';
import 'package:rey_test_app/widgets/my_section.dart';

class HomePage extends GetView<HomeController> {
  // final _controller = Get.put(HomeController());
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.customTheme?.homeBgColor,
      body: _buildBody(context),
    );
  }

  _buildBody(BuildContext context) {
    final height = 500.0;
    return Stack(
      children: [
        //bottom layer
        Container(
          height: height,
          decoration: BoxDecoration(
            // color: Colors.red
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.white,
                Colors.white.withAlpha(0),
              ])
          ),
        ),
        //top layer
        _buildContent(context),
      ],
    );
  }

  //
  _buildContent(BuildContext context) {
    final topMargin = MediaQuery.of(context).padding.top;
    return Column(
      children: [
        //search bar
        Container(
          padding: EdgeInsets.only(
            left: Dimens.gap_dp15,
            right: Dimens.gap_dp15,
            bottom: Dimens.gap_dp20,
            top: topMargin,
          ),
          color: Colors.white,
          child: MySearchBar(
            height: 40,
            controller: controller.searchController,
            hint: context.local.homeSearch,
            prefix: Image.asset(
              R.assetsImagesIconSearch,
              width: 22,
              height: 22,
            ),
            suffix: Image.asset(R.assetsImagesIconSet, width: 22, height: 22),
          ),
        ),
        //
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.only(top: Dimens.gap_dp10, bottom: Dimens.gap_dp20),
            child: Column(
              children: [
                //trip
                MySection(
                  sectionType: SectionType.trip,
                  title: context.local.homeTrip,
                  list: controller.trips,
                ),
                Gaps.vGap20,
                //living style
                MySection(
                  sectionType: SectionType.livingStyle,
                  title: context.local.homeLivingStyle,
                  list: controller.livingStyles,
                ),
                Gaps.vGap20,
                //experience
                MySection(
                  sectionType: SectionType.otherExperiences,
                  title: context.local.homeOtherExperience,
                  list: controller.experiences,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
