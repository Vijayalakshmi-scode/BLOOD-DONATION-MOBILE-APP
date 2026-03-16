import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../auth/widgets/custom_app_bar.dart';
import '../../../auth/widgets/date_picker_field.dart';
import '../../../auth/widgets/dropdown_input.dart';
import '../../../auth/widgets/form_input_field.dart';
import '../../../auth/widgets/primary_action_button.dart';
import 'blood_register_controller.dart';

class BloodRegisterView extends GetView<BloodRegisterController> {
  const BloodRegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const CustomAppBar(
              title: 'Donor Registration',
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
                      icon: Icons.bloodtype_rounded,
                      label: 'Personal Information',
                      color: AppColors.bloodPrimary,
                    ),
                    const SizedBox(height: 16),
                    // ── Name ──────────────────────────────────────────────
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
                    // ── Date of Birth + Age ───────────────────────────────
                    Obx(
                      () => DatePickerField(
                        label: 'Date of Birth',
                        selectedDate: controller.selectedDob.value,
                        accentColor: AppColors.bloodPrimary,
                        onDateSelected: controller.onDobSelected,
                        calculatedAge: controller.calculatedAge.value,
                      ),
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
                    const SizedBox(height: 24),
                    _SectionHeader(
                      icon: Icons.science_rounded,
                      label: 'Blood Donation Details',
                      color: AppColors.bloodPrimary,
                    ),
                    const SizedBox(height: 16),
                    // ── Blood Group ───────────────────────────────────────
                    Obx(
                      () => DropdownInput<String>(
                        label: 'Blood Group',
                        hint: 'Select blood group',
                        value: controller.selectedBloodGroup.value,
                        items: BloodRegisterController.bloodGroups
                            .map((g) => DropdownMenuItem(
                                  value: g,
                                  child: Text(g),
                                ))
                            .toList(),
                        onChanged: (v) => controller.selectedBloodGroup.value = v,
                      ),
                    ),
                    Obx(() {
                      final err = controller.bloodGroupError.value;
                      if (err == null) return const SizedBox.shrink();
                      return _ErrorText(err);
                    }),
                    const SizedBox(height: 14),
                    // ── Donations per year ────────────────────────────────
                    Obx(
                      () => DropdownInput<String>(
                        label: 'Donations per Year',
                        hint: 'How often do you donate?',
                        value: controller.selectedDonationsPerYear.value,
                        items: BloodRegisterController.donationFrequencies
                            .map((f) => DropdownMenuItem(
                                  value: f,
                                  child: Text(f),
                                ))
                            .toList(),
                        onChanged: (v) =>
                            controller.selectedDonationsPerYear.value = v,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // ── Availability toggle ───────────────────────────────
                    const Text(
                      'Availability Status',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Obx(() => _AvailabilityToggle(
                          isAvailable: controller.isAvailable.value,
                          onChanged: (v) => controller.isAvailable.value = v,
                        )),
                    const SizedBox(height: 32),
                    // ── Submit ────────────────────────────────────────────
                    Obx(
                      () => PrimaryActionButton(
                        label: 'Register',
                        icon: Icons.how_to_reg_rounded,
                        color: AppColors.bloodPrimary,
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

// ── Private helpers ─────────────────────────────────────────────────────────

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

class _AvailabilityToggle extends StatelessWidget {
  final bool isAvailable;
  final ValueChanged<bool> onChanged;

  const _AvailabilityToggle({
    required this.isAvailable,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ToggleOption(
            label: 'Available Now',
            icon: Icons.check_circle_outline_rounded,
            selected: isAvailable,
            selectedColor: AppColors.bloodPrimary,
            onTap: () => onChanged(true),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ToggleOption(
            label: 'Not Available',
            icon: Icons.cancel_outlined,
            selected: !isAvailable,
            selectedColor: AppColors.textSecondary,
            onTap: () => onChanged(false),
          ),
        ),
      ],
    );
  }
}

class _ToggleOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final Color selectedColor;
  final VoidCallback onTap;

  const _ToggleOption({
    required this.label,
    required this.icon,
    required this.selected,
    required this.selectedColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected
              ? selectedColor.withOpacity(0.1)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? selectedColor : const Color(0xFFE0E0E0),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
                size: 16,
                color: selected ? selectedColor : AppColors.textSecondary),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: selected ? selectedColor : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
