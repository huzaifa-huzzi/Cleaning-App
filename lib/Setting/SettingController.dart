

import 'package:cleaning_app/Resources/Colors.dart';
import 'package:cleaning_app/Resources/Routes.dart';
import 'package:cleaning_app/Resources/TextString.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class SettingController extends GetxController {
  final RxBool hasUnreadNotifications = true.obs;
  final RxString selectedLanguage = TextString.selectedLanguageEnglish.obs;

  final List<String> availableLanguages = const [
    'English',
    'Urdu',
    'Arabic',
  ];

  void onNotificationTap() {
    hasUnreadNotifications.value = false;
  }

  void onNotificationsSettingTap(BuildContext context) {
    context.go(Routes.settingNotification);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(TextString.notificationsSettingSubtitle),
      ),
    );
  }

  // Notification Preferences reactive states
  final RxBool newJobRequestsEnabled = false.obs;
  final RxBool bookingUpdatesEnabled = true.obs;
  final RxBool bookingRemindersEnabled = true.obs;

  final RxBool paymentUpdatesEnabled = false.obs;
  final RxBool verificationUpdatesEnabled = true.obs;
  final RxBool announcementsEnabled = true.obs;


  void toggleNewJobRequests(bool value) {
    newJobRequestsEnabled.value = value;
  }

  void toggleBookingUpdates(bool value) {
    bookingUpdatesEnabled.value = value;
  }

  void toggleBookingReminders(bool value) {
    bookingRemindersEnabled.value = value;
  }

  void togglePaymentUpdates(bool value) {
    paymentUpdatesEnabled.value = value;
  }

  void toggleVerificationUpdates(bool value) {
    verificationUpdatesEnabled.value = value;
  }

  void toggleAnnouncements(bool value) {
    announcementsEnabled.value = value;
  }

  void onLanguageTap(BuildContext context, bool isTablet) {
    final textTheme = Theme.of(context).textTheme;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.containerBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext sheetContext) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.all(isTablet ? 24 : 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  TextString.chooseLanguageTitle,
                  style: textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: isTablet ? 20 : 16,
                    color: AppColors.blackColor,
                  ),
                ),
                const SizedBox(height: 12),
                ...availableLanguages.map((lang) {
                  return Obx(() {
                    final bool isSelected = selectedLanguage.value == lang;
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        lang,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected
                              ? AppColors.primaryColor
                              : AppColors.blackColor,
                        ),
                      ),
                      trailing: isSelected
                          ? const Icon(
                        Icons.check_circle,
                        color: AppColors.primaryColor,
                      )
                          : null,
                      onTap: () {
                        selectedLanguage.value = lang;
                        Navigator.pop(sheetContext);
                      },
                    );
                  });
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void onChangePasswordTap(BuildContext context) {
    context.push(Routes.createPassword);
  }

  void onPrivacySecurityTap(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(TextString.privacySecuritySettingSubtitle),
      ),
    );
  }

  void onTermsConditionsTap(BuildContext context) {
    context.push(Routes.signupTerms);
  }

  void onDeleteAccountTap(BuildContext context, bool isTablet) {
    final textTheme = Theme.of(context).textTheme;

    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.containerBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            TextString.deleteAccountDialogTitle,
            style: textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: isTablet ? 20 : 17,
              color: AppColors.blackColor,
            ),
          ),
          content: Text(
            TextString.deleteAccountDialogMessage,
            style: textTheme.bodyMedium?.copyWith(
              fontSize: isTablet ? 15 : 13,
              color: AppColors.secondaryColor,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                TextString.cancelButton,
                style: textTheme.labelLarge?.copyWith(
                  color: AppColors.secondaryColor,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.redColor,
                foregroundColor: AppColors.whiteColor,
                elevation: 0,
              ),
              onPressed: () {
                Navigator.pop(dialogContext);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(TextString.deleteAccountSettingSubtitle),
                    ),
                  );
                }
              },
              child: Text(
                TextString.confirmButton,
                style: textTheme.labelLarge?.copyWith(
                  color: AppColors.whiteColor,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}