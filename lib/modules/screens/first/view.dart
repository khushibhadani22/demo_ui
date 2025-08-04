import 'package:demo_ui_project/modules/screens/first/model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../constant/color/global_color.dart';
import '../../../constant/const/global_const.dart';
import '../../../constant/style/global_font_style.dart';
import '../../../constant/widget/global_widget_decoration.dart';
import '../../widget/container/container_widget.dart';
import '../../widget/text/text_widget.dart';
import 'controller.dart';

//ignore_for_file: must_be_immutable
class Screen1View extends StatelessWidget {
  Screen1View({super.key});

  Screen1Controller controller = Get.put(Screen1Controller());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
        backgroundColor: primaryColor,
        body: Column(children: [
          Padding(
            padding: const EdgeInsets.only(left: 12, right: 12, top: 35),
            child: Row(children: [
              Expanded(
                  child: Row(children: [
                SvgPicture.asset(totalAppBarIcon, height: 40, width: 40),
                10.horizontalSpace,
                Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("Total", style: appbarStyle),
                      Text("Experience", style: appbarSubStyle)
                    ]),
              ])),
              Expanded(
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                    SvgPicture.asset(coinAppbarIcon),
                    SvgPicture.asset(msgAppbarIcon),
                    SvgPicture.asset(calenderAppbarIcon),
                    SvgPicture.asset(menuAppbarIcon),
                  ]))
            ]),
          ),
          5.verticalSpace,
          Container(height: 1, width: double.infinity, color: dividerColor),
          Expanded(
              flex: 8,
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Expanded(
                            flex: 6,
                            child: Container(
                                height: 105,
                                decoration: timeBoxDecoartion,
                                child: Center(
                                    child: SvgPicture.asset(timeImage)))),
                        10.horizontalSpace,
                        Expanded(
                            flex: 3,
                            child: Container(
                                height: 105,
                                decoration: timeBoxDecoartion,
                                child: Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        richTimeTextWidget(
                                            'WED  ',
                                            ' 19',
                                            timeTextBigStyle.copyWith(
                                                fontWeight: FontWeight.w500),
                                            timeTextBigStyle),
                                        Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              SvgPicture.asset(weatherImage),
                                              10.horizontalSpace,
                                              Text("36°c",
                                                  style: timeTextBigStyle),
                                            ]),
                                        richTimeTextWidget(
                                            'Lucknow',
                                            ',\nUttar Pradesh',
                                            timeTextSmallStyle,
                                            timeTextSmallStyle.copyWith(
                                                fontWeight: FontWeight.w400))
                                      ]),
                                ))),
                      ]),
                      10.verticalSpace,
                      Row(
                          children: cardItems.map((e) {
                        return cardItemWidget(e);
                      }).toList()),
                      15.verticalSpace,
                      Stack(
                        alignment: Alignment.centerRight,
                        children: [
                          SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Padding(
                                  padding: const EdgeInsets.only(
                                      right: 8.0, left: 0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      ...controller.tabs
                                          .map((BottomMenuItem item) {
                                        return Padding(
                                            padding: EdgeInsets.only(right: 10),
                                            child: tabItemWidget(
                                                item, controller));
                                      }),
                                      50.horizontalSpace
                                    ],
                                  ))),
                          Container(
                              width: 50.w,
                              height: 40.sp,
                              padding: EdgeInsets.all(3.sp),
                              decoration: circleDecoration,
                              child: tabItemConditionWidget())
                        ],
                      ),
                      15.verticalSpace,
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                              children: homeMainCard.map((e) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Container(
                                  decoration: BoxDecoration(
                                      color: e['bgColor'],
                                      borderRadius: BorderRadius.circular(10)),
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        5.verticalSpace,
                                        listTileContainerWidget(
                                            e['leadingImage'],
                                            e['leadingTitle'],
                                            e['leadingSubTitle']),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 10, right: 10),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(e['heading'],
                                                  style:
                                                      listTileHeadingTextStyle),
                                              5.verticalSpace,
                                              Text(e['subTitle'],
                                                  style: screenSubDetailsStyle),
                                              if (e['image'] == null)
                                                10.verticalSpace,
                                              Row(children: [
                                                Expanded(
                                                    flex: 2,
                                                    child: Text(e['status'],
                                                        style: TextStyle(
                                                          color:
                                                              e['statusColor'],
                                                          fontFamily: 'SFPro',
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 12,
                                                        ))),
                                                Expanded(
                                                    flex: e['image'] == null
                                                        ? 7
                                                        : 4,
                                                    child: Text(
                                                        "Overdue 24 HRS : 12 MIN",
                                                        style: TextStyle(
                                                          color:
                                                              e['statusColor'],
                                                          fontFamily: 'SFPro',
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontSize: 12,
                                                        ))),
                                                if (e['image'] != null)
                                                  Expanded(
                                                      flex: 3,
                                                      child: Image.asset(
                                                          e['image']))
                                              ])
                                            ],
                                          ),
                                        ),
                                        10.verticalSpace
                                      ])),
                            );
                          }).toList()),
                        ),
                      ),
                    ]),
              ))
        ])));
  }
}
