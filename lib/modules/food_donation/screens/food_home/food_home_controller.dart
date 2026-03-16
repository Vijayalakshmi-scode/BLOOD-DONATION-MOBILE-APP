import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_routes.dart';

class FoodHomeController extends GetxController {
  final currentTab = 0.obs;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  // ── Mock user profile ─────────────────────────────────────────────────────
  static const userName = 'Ananya Sharma';
  static const userRole = 'Food Giver';
  static const userLocation = 'Mumbai';
  static const totalDonations = 12;

  // ── Mock food donations ───────────────────────────────────────────────────
  static const donations = <Map<String, Object>>[
    {'food': 'Dal Rice (10 portions)', 'location': 'Bandra West',     'time': '30 min ago', 'type': 'Home',       'available': true},
    {'food': 'Biryani (30 portions)',  'location': 'Andheri East',    'time': '1 hr ago',   'type': 'Restaurant', 'available': true},
    {'food': 'Bread & Vegetables',     'location': 'Dadar',           'time': '2 hrs ago',  'type': 'Event',      'available': true},
    {'food': 'Khichdi (15 portions)',  'location': 'Borivali',        'time': '3 hrs ago',  'type': 'Home',       'available': false},
    {'food': 'Sabzi Roti (20 plates)', 'location': 'Kurla',           'time': '4 hrs ago',  'type': 'Home',       'available': true},
  ];

  // ── Mock food requests ────────────────────────────────────────────────────
  static const requests = <Map<String, Object>>[
    {'name': 'Ramesh Family',  'location': 'Dharavi',       'members': 4},
    {'name': 'Old Age Home',   'location': 'Malad West',    'members': 25},
    {'name': 'Sharma Family',  'location': 'Ghatkopar',     'members': 3},
    {'name': 'Orphanage NGO',  'location': 'Santacruz',     'members': 40},
  ];

  // ── Actions ───────────────────────────────────────────────────────────────
  void changeTab(int index) => currentTab.value = index;
  void openDrawer() => scaffoldKey.currentState?.openDrawer();
  void logout() => Get.offAllNamed(AppRoutes.moduleSelection);
}
