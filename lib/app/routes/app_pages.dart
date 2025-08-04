import 'package:get/get.dart';
import '../../modules/screens/first/controller.dart';
import '../../modules/screens/first/view.dart';
import '../../modules/screens/main/main_controller.dart';
import '../../modules/screens/main/main_screen.dart';
import '../../modules/screens/second/controller.dart';
import '../../modules/screens/second/view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.mainScreen,
      page: () => MainScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MainController());
      }),
    ),
    GetPage(
      name: AppRoutes.screen1,
      page: () => Screen1View(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => Screen1Controller());
      }),
    ),
    GetPage(
      name: AppRoutes.screen2,
      page: () => Screen2View(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => Screen2Controller());
      }),
    ),
  ];
}
