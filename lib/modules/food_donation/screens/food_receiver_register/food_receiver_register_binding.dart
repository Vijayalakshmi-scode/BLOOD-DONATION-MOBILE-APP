import 'package:get/get.dart';

import 'food_receiver_register_controller.dart';

class FoodReceiverRegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FoodReceiverRegisterController>(
        () => FoodReceiverRegisterController());
  }
}
