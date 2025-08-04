import 'package:get/get.dart';

import 'model.dart';

class Screen1Controller extends GetxController {
  var selectedIndex = 0.obs;

  var tabs = <BottomMenuItem>[
    BottomMenuItem(title: "Feed", isSelected: false),
    BottomMenuItem(title: "Timebox", isSelected: true),
    BottomMenuItem(title: "Habits", isSelected: false),
    BottomMenuItem(title: "Water", isSelected: false),
    BottomMenuItem(title: "Completed", isSelected: false),
  ].obs;

  void selectTab(title) {
    tabs.value = tabs.map((item) {
      return item.copyWith(isSelected: item.title == title);
    }).toList();
  }
}
