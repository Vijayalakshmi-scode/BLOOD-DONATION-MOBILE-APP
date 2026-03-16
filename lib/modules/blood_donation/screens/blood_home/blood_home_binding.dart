import 'package:get/get.dart';

import 'blood_home_controller.dart';

class BloodHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BloodHomeController>(() => BloodHomeController());
  }
}
