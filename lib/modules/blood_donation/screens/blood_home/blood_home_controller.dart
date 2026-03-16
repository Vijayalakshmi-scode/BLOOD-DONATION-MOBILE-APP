import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_routes.dart';

class BloodHomeController extends GetxController {
  final currentTab = 0.obs;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  // ── Mock user profile ─────────────────────────────────────────────────────
  static const userName = 'Rahul Sharma';
  static const userBloodGroup = 'O+';
  static const userLocation = 'New Delhi';
  static const totalDonations = 7;

  // ── Mock donors ───────────────────────────────────────────────────────────
  static const donors = <Map<String, Object>>[
    {'name': 'Priya Patel',   'blood': 'A+',  'distance': '0.8 km', 'available': true,  'count': 12},
    {'name': 'Arjun Kumar',   'blood': 'B-',  'distance': '1.2 km', 'available': false, 'count': 3},
    {'name': 'Sunita Rao',    'blood': 'AB+', 'distance': '2.1 km', 'available': true,  'count': 8},
    {'name': 'Vikram Singh',  'blood': 'O-',  'distance': '3.0 km', 'available': true,  'count': 5},
    {'name': 'Meena Devi',    'blood': 'A-',  'distance': '4.5 km', 'available': true,  'count': 2},
  ];

  // ── Mock blood requests ───────────────────────────────────────────────────
  static const requests = <Map<String, Object>>[
    {'patient': 'Amit Joshi',    'blood': 'B+',  'location': 'AIIMS, Delhi',       'urgent': true,  'units': 2},
    {'patient': 'Kavita Nair',   'blood': 'O-',  'location': 'Apollo Hospital',    'urgent': false, 'units': 1},
    {'patient': 'Rajesh Gupta',  'blood': 'AB-', 'location': 'Fortis, Gurgaon',   'urgent': true,  'units': 3},
    {'patient': 'Lalita Sharma', 'blood': 'A-',  'location': 'Max Hospital',       'urgent': false, 'units': 1},
  ];

  static const rareBloodTypes = ['AB-', 'O-', 'B-', 'A-'];

  // ── Actions ───────────────────────────────────────────────────────────────
  void changeTab(int index) => currentTab.value = index;
  void openDrawer() => scaffoldKey.currentState?.openDrawer();
  void logout() => Get.offAllNamed(AppRoutes.moduleSelection);
}
