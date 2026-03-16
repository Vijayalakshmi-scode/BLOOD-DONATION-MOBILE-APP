import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_routes.dart';

class FoodGiverRegisterController extends GetxController {
  // ── Observables ──────────────────────────────────────────────────────────
  final isSubmitting = false.obs;
  final selectedFoodType = RxnString();
  final selectedFrequency = RxnString();

  // ── Form error states ─────────────────────────────────────────────────────
  final nameError = RxnString();
  final locationError = RxnString();
  final foodTypeError = RxnString();

  // ── Non-observable state ──────────────────────────────────────────────────
  final nameController = TextEditingController();
  final locationController = TextEditingController();
  final phoneController = TextEditingController();

  // ── Constants ─────────────────────────────────────────────────────────────
  static const foodTypes = ['Home Cooked','Event / Bulk','Others'];
  static const frequencies = [
    'Daily',
    'Few times a week',
    'Weekly',
    'Occasionally',
  ];

  // ── Lifecycle ─────────────────────────────────────────────────────────────
  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      phoneController.text = (args['phone'] as String?) ?? '';
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    locationController.dispose();
    phoneController.dispose();
    super.onClose();
  }

  // ── Actions ───────────────────────────────────────────────────────────────
  bool _validate() {
    bool valid = true;
    if (nameController.text.trim().isEmpty) {
      nameError.value = 'Please enter your full name';
      valid = false;
    } else {
      nameError.value = null;
    }
    if (locationController.text.trim().isEmpty) {
      locationError.value = 'Please enter your location';
      valid = false;
    } else {
      locationError.value = null;
    }
    if (selectedFoodType.value == null) {
      foodTypeError.value = 'Please select food donation type';
      valid = false;
    } else {
      foodTypeError.value = null;
    }
    return valid;
  }

  Future<void> submit() async {
    if (!_validate()) return;
    isSubmitting.value = true;
    await Future.delayed(const Duration(milliseconds: 800));
    Get.offAllNamed(AppRoutes.foodHome);
  }
}
