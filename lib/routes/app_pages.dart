import 'package:get/get.dart';

import '../modules/auth/screens/module_selection/module_selection_binding.dart';
import '../modules/auth/screens/module_selection/module_selection_view.dart';
import '../modules/auth/screens/splash/splash_binding.dart';
import '../modules/auth/screens/splash/splash_view.dart';
import '../modules/blood_donation/screens/blood_home/blood_home_binding.dart';
import '../modules/blood_donation/screens/blood_home/blood_home_view.dart';
import '../modules/food_donation/screens/food_home/food_home_binding.dart';
import '../modules/food_donation/screens/food_home/food_home_view.dart';
import 'app_routes.dart';

abstract class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.moduleSelection,
      page: () => const ModuleSelectionView(),
      binding: ModuleSelectionBinding(),
    ),
    GetPage(
      name: AppRoutes.bloodHome,
      page: () => const BloodHomeView(),
      binding: BloodHomeBinding(),
    ),
    GetPage(
      name: AppRoutes.foodHome,
      page: () => const FoodHomeView(),
      binding: FoodHomeBinding(),
    ),
  ];
}
