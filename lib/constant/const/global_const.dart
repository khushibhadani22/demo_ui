//ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../modules/screens/second/model.dart';
import '../color/global_color.dart';

//app bar icons
const String totalAppBarIcon = "assets/image/svg/total_appbar.svg";
const String coinAppbarIcon = "assets/image/svg/coin_appbar.svg";
const String msgAppbarIcon = "assets/image/svg/message_appbar.svg";
const String calenderAppbarIcon = "assets/image/svg/calendar_appbar.svg";
const String menuAppbarIcon = "assets/image/svg/menu_appbar.svg";

//app bar icons 2
const String pocketAppbarIcon = "assets/image/png/pocket_appbar_2.png";
const String addAppbarIcon = "assets/image/svg/add_appbar_2.svg";
const String menuAppbarIcon2 = "assets/image/svg/menu_appbar_2.svg";

//Screen 1 all icon and image
const String timeImage = "assets/image/svg/time_show_screen_!.svg";
const String weatherImage = "assets/image/svg/sun_screen_1.svg";
const String upArrowImage = "assets/image/svg/arrow_up_screen_1.svg";
const String addImage = "assets/image/svg/add_tab_screen_1.svg";
const String listLeadingImageFirst = "assets/image/png/carpate_screen_1.png";
const String listLeadingImageSecond = "assets/image/png/dice_screen_1.png";
const String refreshIcon = "assets/image/svg/refresh_screen_1.svg";
const String checkIcon = "assets/image/svg/check_screen_1.svg";
const String rowImage = "assets/image/png/row_screen_1.png";

//Screen 2 all icon and image
const String bankIcon = "assets/image/svg/bank_screen_2.svg";
const String cardIcon = "assets/image/svg/card_screen_2.svg";
const String keySquareIcon = "assets/image/svg/key_square_screen_2.svg";
const String moneyCardIcon = "assets/image/svg/money_card_screen_2.svg";
const String userIdIcon = "assets/image/svg/user_id_screen_2.svg";
const String mainCardScreenImage = "assets/image/png/card_screen_2.png";
const String profileImage = "assets/image/png/profile_screen_2.png";
const String discoverImage = "assets/image/png/discover_card_screen_2.png";
const String visaCardImage = "assets/image/png/visa_card_screen_2.png";
const String rupayCardImage = "assets/image/png/rupay_card_screen_2.png";
const String americanCardImage =
    "assets/image/png/american_express_card_screen_2.png";
const String oneCardImage = "assets/image/png/one_card_screen_2.png";
const String cardChipImage = "assets/image/svg/card_chip_screen_2.svg";

//Screen 1 List
final List<Map<String, dynamic>> cardItems = [
  {'title': 'Workspace', 'color': item1Color, 'tag': 'Soon'},
  {'title': 'Trackers', 'color': item2Color},
  {'title': 'Journal', 'color': item3Color, 'tag': 'NEW'},
  {'title': 'View All', 'color': item4Color, 'icon': upArrowImage},
];
final List<Map<String, dynamic>> homeMainCard = [
  {
    'bgColor': mainContainerColor,
    'leadingImage': listLeadingImageFirst,
    'leadingTitle': "Routine",
    'leadingSubTitle': true,
    'heading': "Work to do.",
    'subTitle':
        "Attended a printmaking workshop at NGMA, a week's work. Loose old sketches in my sketchbook turned into this design.",
    'status': "ONGOING",
    'statusColor': cardOngoingTextColor,
    'time': "Overdue 24 HRS : 12 MIN",
    'image': rowImage
  },
  {
    'bgColor': mainContainer2Color,
    'leadingImage': listLeadingImageSecond,
    'leadingTitle': "Routine",
    'leadingSubTitle': true,
    'heading': "Today is the big day.",
    'subTitle': "Attended a printmaking workshop at NGMA, a week's work.",
    'status': "RUNNING",
    'statusColor': cardRunningTextColor,
    'time': "TIME LEFT 02 HRS: 12 MIN"
  },
  {
    'bgColor': mainContainer3Color,
    'leadingImage': listLeadingImageFirst,
    'leadingTitle': "Routine",
    'leadingSubTitle': false,
    'heading': "Today is the big day.",
    'subTitle': "Attended a printmaking workshop at NGMA.",
    'status': "PENDING",
    'statusColor': cardPendingTextColor,
    'time': "START IN 12 HRS: 10 MIN"
  },
  {
    'bgColor': mainContainer4Color,
    'leadingImage': listLeadingImageFirst,
    'leadingTitle': "Routine",
    'leadingSubTitle': true,
    'heading': "Work to do.",
    'subTitle':
        "Attended a printmaking workshop at NGMA, a week's work. Loose old sketches in my sketchbook turned into this design.",
    'status': "ONGOING",
    'statusColor': cardOngoingTextColor,
    'time': "Overdue 24 HRS : 12 MIN",
    'image': rowImage
  },
  {
    'bgColor': mainContainer5Color,
    'leadingImage': listLeadingImageFirst,
    'leadingTitle': "Routine",
    'leadingSubTitle': true,
    'heading': "Work to do.",
    'subTitle': "Attended a printmaking.",
    'status': "ONGOING",
    'statusColor': cardOngoingTextColor,
    'time': "Overdue 24 HRS : 12 MIN"
  },
  {
    'bgColor': mainContainer6Color,
    'leadingImage': listLeadingImageSecond,
    'leadingTitle': "Routine",
    'leadingSubTitle': true,
    'heading': "Today is the big day.",
    'subTitle': "Attended a printmaking workshop at NGMA, a week's work.",
    'status': "RUNNING",
    'statusColor': cardRunningTextColor,
    'time': "TIME LEFT 02 HRS: 12 MIN"
  }
];

//screen 2 list
final List<Category> categories = [
  Category(label: 'Cards', imagePath: cardIcon),
  Category(label: 'Bank', imagePath: bankIcon),
  Category(label: 'ID\'s', imagePath: userIdIcon),
  Category(label: 'Business', imagePath: moneyCardIcon),
  Category(label: 'Finance', imagePath: keySquareIcon),
];

//Bottom bar icons
const String homeIcon = "assets/image/svg/home_bottom.svg";
const String challengeIcon = "assets/image/svg/challenge_bottom.svg";
const String pomodoroIcon = "assets/image/svg/pomodoro_bottom.svg";
const String timeboxIcon = "assets/image/svg/timebox_bottom.svg";
const String accountIcon = "assets/image/png/account_bottom.png";

//Bottom bar list
final List<BottomNavigationBarItem> bottomItems = [
  BottomNavigationBarItem(icon: SvgPicture.asset(homeIcon), label: "HOME"),
  BottomNavigationBarItem(
      icon: SvgPicture.asset(challengeIcon), label: "CHALLENGE"),
  BottomNavigationBarItem(
      icon: SvgPicture.asset(pomodoroIcon), label: "POMODORO"),
  BottomNavigationBarItem(
      icon: SvgPicture.asset(timeboxIcon), label: "TIMEBOX"),
  BottomNavigationBarItem(icon: Image.asset(accountIcon), label: "ACCOUNT")
];

//BoxShadows
final List<BoxShadow> boxShadowAppbar2 = [
  BoxShadow(
      color: shadowColor,
      blurRadius: 12.sp,
      offset: Offset(4.sp, 4.sp),
      spreadRadius: 0),
  BoxShadow(
      color: const Color(0x33798697),
      blurRadius: 12.sp,
      offset: Offset(-4.sp, -4.sp),
      spreadRadius: 0)
];
