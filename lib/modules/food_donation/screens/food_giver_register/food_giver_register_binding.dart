import 'package:get/get.dart';

import 'food_giver_register_controller.dart';

class FoodGiverRegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FoodGiverRegisterController>(() => FoodGiverRegisterController());
  }
}
