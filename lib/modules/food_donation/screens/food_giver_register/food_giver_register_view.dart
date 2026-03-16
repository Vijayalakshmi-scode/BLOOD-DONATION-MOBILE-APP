import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../auth/widgets/custom_app_bar.dart';
import '../../../auth/widgets/dropdown_input.dart';
import '../../../auth/widgets/form_input_field.dart';
import '../../../auth/widgets/primary_action_button.dart';
import 'food_giver_register_controller.dart';

class FoodGiverRegisterView extends GetView<FoodGiverRegisterController> {
  const FoodGiverRegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const CustomAppBar(
              title: 'Food Giver',
              showBack: true,
              isCompact: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24),
                    _SectionHeader(
                      icon: Icons.volunteer_activism_rounded,
                      label: 'Your Information',
                      color: AppColors.foodPrimary,
                    ),
                    const SizedBox(height: 16),
                    // ── Name ─────────────────────────────────────────────
                    FormInputField(
                      label: 'Full Name',
                      hint: 'Enter your full name',
                      controller: controller.nameController,
                    ),
                    Obx(() {
                      final err = controller.nameError.value;
                      if (err == null) return const SizedBox.shrink();
                      return _ErrorText(err);
                    }),
                    const SizedBox(height: 14),
                    // ── Mobile (pre-filled, disabled) ─────────────────────
                    FormInputField(
                      label: 'Mobile Number',
                      hint: '',
                      controller: controller.phoneController,
                      keyboardType: TextInputType.phone,
                      enabled: false,
                      suffixIcon: const Icon(Icons.lock_outline_rounded,
                          size: 16, color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 14),
                    // ── Location ──────────────────────────────────────────
                    FormInputField(
                      label: 'Location',
                      hint: 'City / Area',
                      controller: controller.locationController,
                      suffixIcon: const Icon(Icons.location_on_outlined,
                          size: 18, color: AppColors.textSecondary),
                    ),
                    Obx(() {
                      final err = controller.locationError.value;
                      if (err == null) return const SizedBox.shrink();
                      return _ErrorText(err);
                    }),
                    const SizedBox(height: 24),
                    _SectionHeader(
                      icon: Icons.restaurant_menu_rounded,
                      label: 'Donation Details',
                      color: AppColors.foodPrimary,
                    ),
                    const SizedBox(height: 16),
                    // ── Food type ─────────────────────────────────────────
                    Obx(
                      () => DropdownInput<String>(
                        label: 'Type of Food Donation',
                        hint: 'Select food type',
                        value: controller.selectedFoodType.value,
                        items: FoodGiverRegisterController.foodTypes
                            .map((t) => DropdownMenuItem(
                                  value: t,
                                  child: Text(t),
                                ))
                            .toList(),
                        onChanged: (v) =>
                            controller.selectedFoodType.value = v,
                      ),
                    ),
                    Obx(() {
                      final err = controller.foodTypeError.value;
                      if (err == null) return const SizedBox.shrink();
                      return _ErrorText(err);
                    }),
                    const SizedBox(height: 14),
                    // ── Frequency ─────────────────────────────────────────
                    Obx(
                      () => DropdownInput<String>(
                        label: 'Food Availability Frequency',
                        hint: 'How often can you donate?',
                        value: controller.selectedFrequency.value,
                        items: FoodGiverRegisterController.frequencies
                            .map((f) => DropdownMenuItem(
                                  value: f,
                                  child: Text(f),
                                ))
                            .toList(),
                        onChanged: (v) =>
                            controller.selectedFrequency.value = v,
                      ),
                    ),
                    const SizedBox(height: 32),
                    // ── Submit ────────────────────────────────────────────
                    Obx(
                      () => PrimaryActionButton(
                        label: 'Register as Food Giver',
                        icon: Icons.how_to_reg_rounded,
                        color: AppColors.foodPrimary,
                        isLoading: controller.isSubmitting.value,
                        onPressed: controller.isSubmitting.value
                            ? null
                            : controller.submit,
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

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _SectionHeader({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 16, color: color),
        ),
        const SizedBox(width: 10),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _ErrorText extends StatelessWidget {
  final String message;
  const _ErrorText(this.message);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 5, left: 4),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded,
              size: 13, color: Colors.red.shade600),
          const SizedBox(width: 4),
          Text(
            message,
            style: TextStyle(fontSize: 12, color: Colors.red.shade600),
          ),
        ],
      ),
    );
  }
}
