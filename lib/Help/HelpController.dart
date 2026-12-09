

import 'package:cleaning_app/Resources/Routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class HelpController extends GetxController {
  final RxBool hasUnreadNotifications = true.obs;
  final RxInt currentNavIndex = 3.obs;

  final RxInt expandedFaqIndex = (-1).obs;

  void toggleFaq(int index) {
    if (expandedFaqIndex.value == index) {
      expandedFaqIndex.value = -1;
    } else {
      expandedFaqIndex.value = index;
    }
  }

  void onNotificationTap() {
    hasUnreadNotifications.value = false;
  }

  void onJobsAndBookingsTap(BuildContext context) {
    context.push(Routes.helpJob);
  }

  void onPaymentAndCommissionTap() {
    Get.toNamed('/payment-commission-help');
  }

  void onAccountAndVerificationTap() {
    Get.toNamed('/account-verification-help');
  }

  void onAppAndTechnicalTap() {
    Get.toNamed('/app-technical-help');
  }

  void onContactSupportTap() {
    Get.toNamed('/contact-support');
  }

  void onMySupportRequestsTap() {
    Get.toNamed('/my-support-requests');
  }

  void onBottomNavTap(int index) {
    currentNavIndex.value = index;
  }
}