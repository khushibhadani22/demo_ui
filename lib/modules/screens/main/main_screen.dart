import 'package:demo_ui_project/modules/screens/main/main_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../constant/color/global_color.dart';
import '../../../constant/const/global_const.dart';
import '../../../constant/style/global_font_style.dart';

//ignore_for_file: must_be_immutable
class MainScreen extends StatelessWidget {
  MainScreen({super.key});
  MainController controller = Get.put(MainController());
  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
        backgroundColor: primaryColor,
        body: PageView(
          controller: controller.pageController,
          onPageChanged: controller.onPageChanged,
          physics: const NeverScrollableScrollPhysics(),
          children: controller.pages, // optional: disable swipe
        ),
        bottomNavigationBar: Theme(
            data: Theme.of(context).copyWith(
                splashColor: transparentColor,
                highlightColor: transparentColor,
                splashFactory: NoSplash.splashFactory),
            child: BottomNavigationBar(
                backgroundColor: primaryColor,
                elevation: 0.0,
                currentIndex: controller.selectedIndex.value,
                onTap: controller.onItemTapped,
                type: BottomNavigationBarType.fixed,
                items: bottomItems,
                selectedLabelStyle: activeLabelStyle,
                unselectedLabelStyle: unActiveLabelStyle,
                selectedItemColor: whiteColor,
                unselectedItemColor: greayColor))));
  }
}
