import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/mobile_input_field.dart';
import '../../widgets/primary_action_button.dart';
import 'login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const CustomAppBar(
              title: 'Login',
              subtitle: 'Verify your mobile number to continue',
              showBack: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 32),
                    const Text(
                      'Mobile Number',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Obx(
                      () => MobileInputField(
                        controller: controller.phoneController,
                        errorText: controller.phoneError.value,
                        accentColor: controller.accentColor,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Obx(
                      () => PrimaryActionButton(
                        label: 'Send OTP',
                        icon: Icons.send_rounded,
                        isLoading: controller.isSending.value,
                        color: controller.accentColor,
                        onPressed: controller.isSending.value
                            ? null
                            : controller.sendOtp,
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
