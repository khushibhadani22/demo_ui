//ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../constant/color/global_color.dart';
import '../../../constant/const/global_const.dart';
import '../../../constant/style/global_font_style.dart';
import '../../../constant/widget/global_widget_decoration.dart';
import '../../widget/container/container_widget.dart';
import 'controller.dart';

//ignore_for_file: must_be_immutable
class Screen2View extends StatelessWidget {
  Screen2View({super.key});

  Screen2Controller controller = Get.put(Screen2Controller());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
        backgroundColor: primary2Color,
        body: Column(children: [
          Column(children: [
            Padding(
              padding: EdgeInsets.only(left: 12, right: 12, top: 35),
              child: Row(children: [
                Expanded(
                    child: Row(children: [
                  Container(
                      height: 40,
                      width: 40,
                      decoration: appbarWithImageDecoration),
                  10.horizontalSpace,
                  Text("MY POCKET", style: appbar2TitleStyle),
                ])),
                Expanded(
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                      Container(
                          decoration: appbar2Decoration,
                          child: SvgPicture.asset(addAppbarIcon)),
                      5.horizontalSpace,
                      Container(
                          decoration: appbar2Decoration,
                          child: SvgPicture.asset(menuAppbarIcon2))
                    ]))
              ]),
            ),
            10.verticalSpace,
            Container(
                width: double.infinity,
                height: 50,
                color: subPrimaryColor,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(children: [
                      5.horizontalSpace,
                      iconAndTextMixRowWidget(cardIcon, "CARDS", 0,
                          color: whiteColor),
                      iconAndTextMixRowWidget(bankIcon, "BANK", 1,
                          imageColor: whiteColor.withOpacity(0.5)),
                      iconAndTextMixRowWidget(userIdIcon, "ID’S", 2,
                          imageColor: whiteColor.withOpacity(0.5)),
                      iconAndTextMixRowWidget(moneyCardIcon, "BUSINESS", 3,
                          imageColor: whiteColor.withOpacity(0.5)),
                      iconAndTextMixRowWidget(keySquareIcon, "PASSWORDS", 4,
                          imageColor: whiteColor.withOpacity(0.5)),
                    ]),
                  ),
                )),
          ]),
          10.verticalSpace,
          Expanded(
              child: SingleChildScrollView(
                  child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Stack(
                          children: controller.creditCardList
                              .asMap()
                              .entries
                              .map((entry) {
                        int index = entry.key;
                        final data = entry.value;
                        return Padding(
                          padding: EdgeInsets.only(top: index * 70.sp),
                          child: SizedBox(
                              height: 220.h,
                              width: double.infinity,
                              child: Stack(
                                  alignment: Alignment.topCenter,
                                  children: [
                                    Image.asset(mainCardScreenImage,
                                        fit: BoxFit.fill,
                                        color: data.cardBGColor,
                                        width: double.infinity),
                                    Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 16.w),
                                        child: Column(children: [
                                          Container(
                                              height: 4.sp,
                                              width: 30.sp,
                                              decoration: BoxDecoration(
                                                  color: data.cardBGColor,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          2.sp))),
                                          Padding(
                                              padding:
                                                  EdgeInsets.only(top: 20.h),
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Row(children: [
                                                      Text(data.title ?? '',
                                                          style:
                                                              cardCreditStyle),
                                                      if (data.title !=
                                                          "MY PROFILE") ...[
                                                        Padding(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        3.w),
                                                            child: Container(
                                                                height: 10.sp,
                                                                width: 1.5.sp,
                                                                decoration:
                                                                    cardScreen2MainDecoration)),
                                                        Text('CREDIT',
                                                            style:
                                                                cardCreditStyle)
                                                      ]
                                                    ]),
                                                    if (data.title ==
                                                        "MY PROFILE")
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .end,
                                                        children: [
                                                          Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .end,
                                                              children: [
                                                                Text("Welcome",
                                                                    style:
                                                                        profileSmallTextStyle),
                                                                Text("Dedo Ray",
                                                                    style:
                                                                        profileBigTextStyle)
                                                              ]),
                                                          SizedBox(width: 5.w),
                                                          Image.asset(
                                                              data.cardIcon ??
                                                                  '',
                                                              height: 40.sp,
                                                              width: 40.sp)
                                                        ],
                                                      )
                                                    else if (data.title ==
                                                        "ONE CARD")
                                                      Image.asset(
                                                          data.cardIcon ?? '',
                                                          height: 18.sp,
                                                          width: 40.sp)
                                                    else
                                                      Image.asset(
                                                          data.cardIcon ?? '',
                                                          height: 17.h,
                                                          width: 70.w)
                                                  ])),
                                          if (index + 1 ==
                                              controller
                                                  .creditCardList.length) ...[
                                            35.verticalSpace,
                                            Container(
                                                width: double.infinity,
                                                padding: EdgeInsets.only(
                                                    bottom: 10.sp),
                                                child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                          "1263 **** **** 8753",
                                                          style:
                                                              cardCreditNumberStyle),
                                                      5.verticalSpace,
                                                      Row(
                                                        children: [
                                                          Expanded(
                                                              flex: 6,
                                                              child: Row(
                                                                  children: [
                                                                    Text(
                                                                        "DODO RAY",
                                                                        style:
                                                                            cardCreditDateStyle),
                                                                    10.horizontalSpace,
                                                                    Text(
                                                                        "12/24",
                                                                        style:
                                                                            cardCreditDateStyle),
                                                                    10.horizontalSpace,
                                                                    Text("***",
                                                                        style:
                                                                            cardCreditDateStyle),
                                                                  ])),
                                                          Expanded(
                                                            flex: 2,
                                                            child: SvgPicture
                                                                .asset(
                                                                    cardChipImage),
                                                          )
                                                        ],
                                                      ),
                                                    ])),
                                          ]
                                        ]))
                                  ])),
                        );
                      }).toList()))))
        ])));
  }
}
