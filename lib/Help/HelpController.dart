

import 'package:cleaning_app/Resources/Routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class HelpController extends GetxController {
  final RxBool hasUnreadNotifications = true.obs;
  final RxInt currentNavIndex = 3.obs;

  final RxInt expandedFaqIndex = (-1).obs;
  final RxInt expandedPaymentFaqIndex = (-1).obs;

  void toggleFaq(int index) {
    if (expandedFaqIndex.value == index) {
      expandedFaqIndex.value = -1;
    } else {
      expandedFaqIndex.value = index;
    }
  }
  void togglePaymentFaq(int index) {
    if (expandedPaymentFaqIndex.value == index) {
      expandedPaymentFaqIndex.value = -1;
    } else {
      expandedPaymentFaqIndex.value = index;
    }
  }
  final RxInt expandedAccountFaqIndex = (-1).obs;

  void toggleAccountFaq(int index) {
    if (expandedAccountFaqIndex.value == index) {
      expandedAccountFaqIndex.value = -1;
    } else {
      expandedAccountFaqIndex.value = index;
    }
  }
  final RxInt expandedAppFaqIndex = (-1).obs;

  void toggleAppFaq(int index) {
    if (expandedAppFaqIndex.value == index) {
      expandedAppFaqIndex.value = -1;
    } else {
      expandedAppFaqIndex.value = index;
    }
  }

  void onNotificationTap() {
    hasUnreadNotifications.value = false;
  }

  void onJobsAndBookingsTap(BuildContext context) {
    context.push(Routes.helpJob);
  }

  void onPaymentAndCommissionTap(BuildContext context) {
    context.push(Routes.helpPayment);
  }

  void onAccountAndVerificationTap(BuildContext context) {
    context.push(Routes.helpAccount);
  }

  void onAppAndTechnicalTap(BuildContext context) {
    context.push(Routes.helpApp);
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