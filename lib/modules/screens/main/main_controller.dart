import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../first/view.dart';
import '../second/view.dart';

class MainController extends GetxController {
  var selectedIndex = 0.obs;
  late PageController pageController;

  @override
  void onInit() {
    pageController = PageController(initialPage: selectedIndex.value);
    super.onInit();
  }

  final List<Widget> pages = [
    Screen1View(),
    Screen2View(),
    Center(),
    Center(),
    Center()
  ];

  void onPageChanged(int index) {
    selectedIndex.value = index;
  }

  void onItemTapped(int index) {
    selectedIndex.value = index;
    pageController.jumpToPage(index);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
