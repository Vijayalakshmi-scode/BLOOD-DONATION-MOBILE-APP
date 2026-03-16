import 'package:get/get.dart';

import 'module_selection_controller.dart';

class ModuleSelectionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ModuleSelectionController>(() => ModuleSelectionController());
  }
}
