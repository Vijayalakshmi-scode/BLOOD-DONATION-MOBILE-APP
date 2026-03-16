import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/otp_input_field.dart';
import '../../widgets/primary_action_button.dart';
import 'otp_verification_controller.dart';

class OtpVerificationView extends GetView<OtpVerificationController> {
  const OtpVerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const CustomAppBar(
              title: 'Verify OTP',
              subtitle: 'Enter the OTP sent to your mobile number',
              showBack: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 32),
                    // ── Phone info card ──────────────────────────────────
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x0A000000),
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.phone_android_rounded,
                            color: controller.accentColor,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'OTP sent to',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                controller.maskedPhone,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      'Enter OTP',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // OtpInputField takes no Rx args — no Obx needed
                    OtpInputField(
                      controllers: controller.otpControllers,
                      focusNodes: controller.otpFocusNodes,
                      onChanged: controller.onOtpDigitChanged,
                      onBackspace: controller.onOtpBackspace,
                      accentColor: controller.accentColor,
                    ),
                    // otpError is Rx → Obx is correct here
                    Obx(() {
                      final error = controller.otpError.value;
                      if (error == null) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Row(
                          children: [
                            Icon(Icons.error_outline_rounded,
                                size: 14, color: Colors.red.shade600),
                            const SizedBox(width: 6),
                            Text(
                              error,
                              style: TextStyle(
                                  fontSize: 12, color: Colors.red.shade600),
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 28),
                    // isVerifying is Rx → Obx is correct here
                    Obx(
                      () => PrimaryActionButton(
                        label: 'Verify & Continue',
                        icon: Icons.verified_rounded,
                        isLoading: controller.isVerifying.value,
                        color: controller.accentColor,
                        onPressed: controller.isVerifying.value
                            ? null
                            : controller.verifyOtp,
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
