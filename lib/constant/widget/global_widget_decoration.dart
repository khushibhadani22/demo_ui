// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../color/global_color.dart';
import '../const/global_const.dart';

BoxDecoration timeBoxDecoartion = BoxDecoration(
    color: mainContainerColor, borderRadius: BorderRadius.circular(10.r));
BoxDecoration cardItemSmallWidgetDecoration = BoxDecoration(
    color: timeTextColor, borderRadius: BorderRadius.circular(40));
BoxDecoration shapeContainerDecoartion =
    BoxDecoration(color: selectTabColor, shape: BoxShape.circle);
ShapeDecoration circleDecoration = ShapeDecoration(
    color: timeTextColor,
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.sp),
            bottomLeft: Radius.circular(20.sp))));
BoxDecoration appbar2Decoration =
    BoxDecoration(shape: BoxShape.circle, boxShadow: boxShadowAppbar2);
BoxDecoration appbarWithImageDecoration =
    BoxDecoration(image: DecorationImage(image: AssetImage(pocketAppbarIcon)));
BoxDecoration cardScreen2MainDecoration = BoxDecoration(
    color: whiteColor.withOpacity(0.7),
    borderRadius: BorderRadius.circular(1.sp));
