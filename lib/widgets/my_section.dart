import 'package:flutter/material.dart';
import 'package:rey_test_app/common/const/dimens.dart';
import 'package:rey_test_app/common/const/gaps.dart';
import 'package:rey_test_app/common/extension/context_extension.dart';
import 'package:rey_test_app/common/theme/theme_color.dart';
import 'package:rey_test_app/models/living_style_model.dart';


enum SectionType { trip, livingStyle, otherExperiences }

class MySection extends StatelessWidget {
  final String title;
  final List<LivingStyleModel> list;
  final SectionType sectionType;
  const MySection({
    super.key,
    required this.sectionType,
    required this.title,
    required this.list,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        //section title
        Padding(
          padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: context.customTheme?.primaryTextColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (sectionType == SectionType.trip) ...[
                Text(
                  context.local.homeSeeAll,
                  style: TextStyle(color: Color(0xFF6246EA), fontSize: Dimens.font_sp14),
                ),
              ],
            ],
          ),
        ),
        Gaps.vGap10,

        _buildCardList(context),
      ],
    );
  }

  _buildCardList(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [..._cards(context)],
      ),
    );
  }

  _cards(BuildContext context) {
    if (list.isEmpty) return [SizedBox.shrink()];

    return list.map<Widget>((e) {
    // 假设 e 是模型，构造你的卡片组件
    return _buildCard(context,e);
  }).toList();
  }

  _buildCard(BuildContext context,LivingStyleModel model) {
    final maxWidth = MediaQuery.of(context).size.width;
    return Row(
      children:[
         Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(Dimens.gap_dp8),
        ),
        width:
            sectionType == SectionType.trip
                ? (maxWidth - 15 * 2 - 20 ) / 2
                : maxWidth / 2,
      
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //image
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(Dimens.gap_dp8),
                topRight: Radius.circular(Dimens.gap_dp8),
              ),
              child: Image.asset(
                model.image,
                fit: BoxFit.cover,
                height: 150,
                width: double.infinity,
              ),
            ),
            //text
            Gaps.vGap10,
            Center(
              child: Text(
                model.name,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: ThemeColor.textColor,
                ),
              ),
            ),
            if (sectionType == SectionType.trip) ...[
            Center(
              child: Text(
                '${model.rented_props_count} ${context.local.homeRent}',
                style: TextStyle(
                  fontSize: Dimens.font_sp8,
                  fontWeight: FontWeight.bold,
                  color: context.customTheme?.secondTextColor,
                ),
              ),
            ),
            ],
            Gaps.vGap10
          ],
        ),
      ),
       Gaps.hGap20
      ]
    );
  }
}
