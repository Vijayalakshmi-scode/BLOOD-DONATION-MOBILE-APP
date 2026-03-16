import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../routes/app_routes.dart';

class BloodRegisterController extends GetxController {
  // ── Observables ──────────────────────────────────────────────────────────
  final isSubmitting = false.obs;
  final selectedDob = Rxn<DateTime>();
  final calculatedAge = Rxn<int>();
  final selectedBloodGroup = RxnString();
  final selectedDonationsPerYear = RxnString();
  final isAvailable = true.obs;

  // ── Form error states ─────────────────────────────────────────────────────
  final nameError = RxnString();
  final locationError = RxnString();
  final bloodGroupError = RxnString();

  // ── Non-observable state ──────────────────────────────────────────────────
  final nameController = TextEditingController();
  final locationController = TextEditingController();
  final phoneController = TextEditingController();

  String _selectedModule = 'blood';

  // ── Constants ─────────────────────────────────────────────────────────────
  static const bloodGroups = ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'];
  static const donationFrequencies = ['Once a year', 'Twice a year', '3 times a year', '4+ times a year'];

  // ── Getters ───────────────────────────────────────────────────────────────
  Color get accentColor =>
      _selectedModule == 'food' ? AppColors.foodPrimary : AppColors.bloodPrimary;

  // ── Lifecycle ─────────────────────────────────────────────────────────────
  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      phoneController.text = (args['phone'] as String?) ?? '';
      _selectedModule = (args['module'] as String?) ?? 'blood';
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
  void onDobSelected(DateTime date) {
    selectedDob.value = date;
    final now = DateTime.now();
    int age = now.year - date.year;
    if (now.month < date.month ||
        (now.month == date.month && now.day < date.day)) {
      age--;
    }
    calculatedAge.value = age;
  }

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
    if (selectedBloodGroup.value == null) {
      bloodGroupError.value = 'Please select your blood group';
      valid = false;
    } else {
      bloodGroupError.value = null;
    }
    return valid;
  }

  Future<void> submit() async {
    if (!_validate()) return;
    isSubmitting.value = true;
    await Future.delayed(const Duration(milliseconds: 800));
    Get.offAllNamed(AppRoutes.bloodHome);
  }
}
