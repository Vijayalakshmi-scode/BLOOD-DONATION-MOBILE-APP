import 'package:get/get.dart';

import '../food_giver_register/food_giver_register_binding.dart';
import '../food_giver_register/food_giver_register_view.dart';
import '../food_receiver_register/food_receiver_register_binding.dart';
import '../food_receiver_register/food_receiver_register_view.dart';

class FoodRoleSelectionController extends GetxController {
  String _phone = '';
  String _selectedModule = 'food';

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      _phone = (args['phone'] as String?) ?? '';
      _selectedModule = (args['module'] as String?) ?? 'food';
    }
  }

  void goToGiverRegister() {
    Get.to(
      () => const FoodGiverRegisterView(),
      binding: FoodGiverRegisterBinding(),
      arguments: {'phone': _phone, 'module': _selectedModule},
    );
  }

  void goToReceiverRegister() {
    Get.to(
      () => const FoodReceiverRegisterView(),
      binding: FoodReceiverRegisterBinding(),
      arguments: {'phone': _phone, 'module': _selectedModule},
    );
  }
}
