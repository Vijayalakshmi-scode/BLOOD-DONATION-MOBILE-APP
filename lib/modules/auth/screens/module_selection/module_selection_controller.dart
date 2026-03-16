import 'package:get/get.dart';

import '../login/login_binding.dart';
import '../login/login_view.dart';

class ModuleSelectionController extends GetxController {
  void goToBloodDonation() {
    Get.to(
      () => const LoginView(),
      binding: LoginBinding(),
      arguments: 'blood',
    );
  }

  void goToFoodDonation() {
    Get.to(
      () => const LoginView(),
      binding: LoginBinding(),
      arguments: 'food',
    );
  }
}
