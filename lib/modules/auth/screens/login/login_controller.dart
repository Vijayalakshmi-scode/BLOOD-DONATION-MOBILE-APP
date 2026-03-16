import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../otp_verification/otp_verification_binding.dart';
import '../otp_verification/otp_verification_view.dart';

class LoginController extends GetxController {
  // ── Observables ──────────────────────────────────────────────────────────
  final isSending = false.obs;
  final phoneError = Rxn<String>();

  // ── Non-observable state ──────────────────────────────────────────────────
  final phoneController = TextEditingController();
  String _selectedModule = 'blood';

  // ── Getters ───────────────────────────────────────────────────────────────
  Color get accentColor =>
      _selectedModule == 'food' ? AppColors.foodPrimary : AppColors.bloodPrimary;

  // ── Lifecycle ─────────────────────────────────────────────────────────────
  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is String) _selectedModule = args;
  }

  @override
  void onClose() {
    phoneController.dispose();
    super.onClose();
  }

  // ── Actions ───────────────────────────────────────────────────────────────
  Future<void> sendOtp() async {
    final phone = phoneController.text.trim();
    if (phone.length != 10) {
      phoneError.value = 'Please enter a valid 10-digit mobile number';
      return;
    }
    phoneError.value = null;
    isSending.value = true;

    await Future.delayed(const Duration(seconds: 1));

    isSending.value = false;

    Get.to(
      () => const OtpVerificationView(),
      binding: OtpVerificationBinding(),
      arguments: {'phone': phone, 'module': _selectedModule},
    );
  }
}
