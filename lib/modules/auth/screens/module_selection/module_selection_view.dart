import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/module_card.dart';
import 'module_selection_controller.dart';

class ModuleSelectionView extends GetView<ModuleSelectionController> {
  const ModuleSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const CustomAppBar(
              title: 'Welcome',
              subtitle: 'Choose a service to continue',
            ),
            const SizedBox(height: 32),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'What would you like to do today?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ModuleCard(
                icon: Icons.favorite,
                title: 'Blood Donation',
                subtitle: 'Donate or request blood in your area',
                color: AppColors.bloodPrimary,
                onTap: controller.goToBloodDonation,
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ModuleCard(
                icon: Icons.restaurant,
                title: 'Food Donation',
                subtitle: 'Share meals with those in need',
                color: AppColors.foodPrimary,
                onTap: controller.goToFoodDonation,
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
