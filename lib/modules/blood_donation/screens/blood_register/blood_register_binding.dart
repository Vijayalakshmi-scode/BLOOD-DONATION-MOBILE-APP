import 'package:get/get.dart';

import 'blood_register_controller.dart';

class BloodRegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BloodRegisterController>(() => BloodRegisterController());
  }
}
