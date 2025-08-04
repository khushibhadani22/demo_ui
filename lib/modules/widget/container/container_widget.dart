//ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../constant/color/global_color.dart';
import '../../../constant/const/global_const.dart';
import '../../../constant/style/global_font_style.dart';
import '../../../constant/widget/global_widget_decoration.dart';
import '../../screens/first/controller.dart';
import '../../screens/first/model.dart';
import '../text/text_widget.dart';
//Screen 1 Card Widget

Widget cardItemWidget(data) {
  return Expanded(
    child: Padding(
      padding: const EdgeInsets.only(right: 8.0, top: 8.0),
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          Container(
            height: 87,
            decoration: BoxDecoration(
                color: data['color'], borderRadius: BorderRadius.circular(10)),
            child:
                Center(child: Text("${data['title']}", style: titleTextStyle)),
          ),
          if (data['tag'] != null)
            Padding(
                padding: const EdgeInsets.only(top: 5, right: 5),
                child: Container(
                    padding:
                        EdgeInsets.only(left: 10, right: 10, top: 5, bottom: 5),
                    decoration: cardItemSmallWidgetDecoration,
                    child: Text("${data['tag']}", style: tagSmallTextStyle))),
          if (data['icon'] != null)
            Padding(
                padding: const EdgeInsets.only(top: 5, right: 5),
                child: SvgPicture.asset(data['icon']))
        ],
      ),
    ),
  );
}

Widget tabItemWidget(BottomMenuItem item, Screen1Controller controller) {
  return GestureDetector(
      // onTap: () => controller.selectTab(item.title),
      child: Container(
          padding: EdgeInsets.only(left: 25, right: 25, top: 10, bottom: 10),
          decoration: BoxDecoration(
              color: item.isSelected ? selectTabColor : unSelectTabColor,
              borderRadius: BorderRadius.circular(18)),
          child: Text(item.title,
              style: TextStyle(
                  fontFamily: 'SFPro',
                  color: item.isSelected ? selectTabTextColor : greayColor,
                  fontWeight:
                      item.isSelected ? FontWeight.w600 : FontWeight.w400))));
}

Widget tabItemConditionWidget() {
  return Container(
      padding: EdgeInsets.all(7.sp),
      decoration: shapeContainerDecoartion,
      child: Center(child: SvgPicture.asset(addImage)));
}

Widget listTileContainerWidget(image, title, bool subTitleWithIcon) {
  return ListTile(
    leading: Image.asset(image, height: 48, width: 48),
    title: Text("$title", style: listTileHeadingTextStyle),
    subtitle: subTitleWithIcon == true
        ? Row(children: [
            richTextWithIconWidget(),
            5.horizontalSpace,
            SvgPicture.asset(refreshIcon)
          ])
        : Text("10:15 PM", style: richListTileStyle),
    trailing: SvgPicture.asset(checkIcon),
  );
}

Widget iconAndTextMixRowWidget(image, title, index,
    {Color? color, Color? imageColor}) {
  return Row(children: [
    SvgPicture.asset(
      image,
      color: imageColor,
    ),
    5.horizontalSpace,
    Text("$title", style: listCommonCardStyle.copyWith(color: color)),
    2.horizontalSpace,
    if (index != 4)
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Text('|', style: dividerStyle),
      )
  ]);
}
