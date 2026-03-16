import 'package:get/get.dart';

import 'food_role_selection_controller.dart';

class FoodRoleSelectionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FoodRoleSelectionController>(
        () => FoodRoleSelectionController());
  }
}
