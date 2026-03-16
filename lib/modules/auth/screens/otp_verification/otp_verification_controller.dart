import 'package:blood_donation_app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../blood_donation/screens/blood_register/blood_register_binding.dart';
import '../../../blood_donation/screens/blood_register/blood_register_view.dart';
import '../../../food_donation/screens/food_role_selection/food_role_selection_binding.dart';
import '../../../food_donation/screens/food_role_selection/food_role_selection_view.dart';

class OtpVerificationController extends GetxController {
  // ── Observables ──────────────────────────────────────────────────────────
  final isVerifying = false.obs;
  final otpError = Rxn<String>();

  // ── Non-observable state ──────────────────────────────────────────────────
  final otpControllers = List.generate(4, (_) => TextEditingController());
  final otpFocusNodes = List.generate(4, (_) => FocusNode());

  static const _hardcodedOtp = '1234';
  String _phone = '';
  String _selectedModule = 'blood';

  // ── Getters ───────────────────────────────────────────────────────────────
  Color get accentColor =>
      _selectedModule == 'food' ? AppColors.foodPrimary : AppColors.bloodPrimary;

  String get maskedPhone {
    if (_phone.length < 6) return '+91 $_phone';
    return '+91 ${_phone.substring(0, 4)}XXXXXX';
  }

  // ── Lifecycle ─────────────────────────────────────────────────────────────
  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      _phone = (args['phone'] as String?) ?? '';
      _selectedModule = (args['module'] as String?) ?? 'blood';
    }
  }

  @override
  void onClose() {
    for (final c in otpControllers) {
      c.dispose();
    }
    for (final f in otpFocusNodes) {
      f.dispose();
    }
    super.onClose();
  }

  // ── OTP flow ──────────────────────────────────────────────────────────────
  void onOtpDigitChanged(int index, String value) {
    if (otpError.value != null) otpError.value = null;
    if (value.isNotEmpty && index < 3) {
      otpFocusNodes[index + 1].requestFocus();
    }
  }

  void onOtpBackspace(int index) {
    if (index > 0) {
      otpFocusNodes[index - 1].requestFocus();
    }
  }

  Future<void> verifyOtp() async {
    final entered = otpControllers.map((c) => c.text).join();

    if (entered.length < 4) {
      otpError.value = 'Please enter all 4 digits';
      return;
    }

    if (entered != _hardcodedOtp) {
      otpError.value = 'Incorrect OTP. Please try again.';
      return;
    }

    otpError.value = null;
    isVerifying.value = true;
    await Future.delayed(const Duration(milliseconds: 800));

    if (_selectedModule == 'food') {
      Get.to(
        () => const FoodRoleSelectionView(),
        binding: FoodRoleSelectionBinding(),
        arguments: {'phone': _phone, 'module': 'food'},
      );
    } else {
      Get.to( () => const BloodRegisterView(),
        binding: BloodRegisterBinding(),);
      // Get.to(
      //   () => const BloodRegisterView(),
      //   binding: BloodRegisterBinding(),
      //   arguments: {'phone': _phone, 'module': 'blood'},
      // );
    }
  }
}
