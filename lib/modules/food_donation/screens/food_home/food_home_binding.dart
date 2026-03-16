import 'package:get/get.dart';

import 'food_home_controller.dart';

class FoodHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FoodHomeController>(() => FoodHomeController());
  }
}
