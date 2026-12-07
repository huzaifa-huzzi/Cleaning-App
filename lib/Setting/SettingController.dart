

import 'package:cleaning_app/Resources/Colors.dart';
import 'package:cleaning_app/Resources/Routes.dart';
import 'package:cleaning_app/Resources/TextString.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'dart:io';
import 'package:permission_handler/permission_handler.dart';

class LanguageItem {
  final String name;
  final String countryCode;

  const LanguageItem({
    required this.name,
    required this.countryCode,
  });
}

class SettingController extends GetxController {
  final RxBool hasUnreadNotifications = true.obs;
  final RxString selectedLanguage = TextString.selectedLanguageEnglish.obs;

  // Language Screen reactive states
  final RxString selectedLanguageName = 'English'.obs;
  final RxString selectedLanguageCountryCode = 'GB'.obs;
  final RxString languageSearchQuery = ''.obs;
  final TextEditingController languageSearchController = TextEditingController();

  final List<LanguageItem> allLanguages = const [
    LanguageItem(name: 'English', countryCode: 'GB'),
    LanguageItem(name: 'Arabic', countryCode: 'AE'),
    LanguageItem(name: 'Spanish', countryCode: 'ES'),
    LanguageItem(name: 'French', countryCode: 'FR'),
    LanguageItem(name: 'German', countryCode: 'DE'),
    LanguageItem(name: 'Urdu', countryCode: 'PK'),
    LanguageItem(name: 'Hindi', countryCode: 'IN'),
    LanguageItem(name: 'Chinese', countryCode: 'CN'),
    LanguageItem(name: 'Japanese', countryCode: 'JP'),
    LanguageItem(name: 'Korean', countryCode: 'KR'),
    LanguageItem(name: 'Portuguese', countryCode: 'PT'),
    LanguageItem(name: 'Russian', countryCode: 'RU'),
    LanguageItem(name: 'Italian', countryCode: 'IT'),
    LanguageItem(name: 'Turkish', countryCode: 'TR'),
    LanguageItem(name: 'Dutch', countryCode: 'NL'),
    LanguageItem(name: 'Indonesian', countryCode: 'ID'),
    LanguageItem(name: 'Malay', countryCode: 'MY'),
    LanguageItem(name: 'Bengali', countryCode: 'BD'),
    LanguageItem(name: 'Persian', countryCode: 'IR'),
    LanguageItem(name: 'Thai', countryCode: 'TH'),
    LanguageItem(name: 'Vietnamese', countryCode: 'VN'),
    LanguageItem(name: 'Polish', countryCode: 'PL'),
    LanguageItem(name: 'Swedish', countryCode: 'SE'),
    LanguageItem(name: 'Norwegian', countryCode: 'NO'),
    LanguageItem(name: 'Danish', countryCode: 'DK'),
    LanguageItem(name: 'Finnish', countryCode: 'FI'),
    LanguageItem(name: 'Greek', countryCode: 'GR'),
    LanguageItem(name: 'Romanian', countryCode: 'RO'),
    LanguageItem(name: 'Ukrainian', countryCode: 'UA'),
    LanguageItem(name: 'Swahili', countryCode: 'KE'),
  ];

  List<LanguageItem> get filteredLanguages {
    final String query = languageSearchQuery.value.trim().toLowerCase();
    if (query.isEmpty) return allLanguages;
    return allLanguages
        .where(
          (item) =>
      item.name.toLowerCase().contains(query) ||
          item.countryCode.toLowerCase().contains(query),
    )
        .toList();
  }

  String getFlagEmoji(String countryCode) {
    return countryCode.toUpperCase().replaceAllMapped(
      RegExp(r'[A-Z]'),
          (match) =>
          String.fromCharCode(match.group(0)!.codeUnitAt(0) + 127397),
    );
  }

  void selectLanguage(LanguageItem item) {
    selectedLanguageName.value = item.name;
    selectedLanguageCountryCode.value = item.countryCode;
    selectedLanguage.value = item.name;
  }

  void onLanguageSearchChanged(String value) {
    languageSearchQuery.value = value;
  }

  void clearLanguageSearch() {
    languageSearchController.clear();
    languageSearchQuery.value = '';
  }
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
    context.go(Routes.settingLanguages);
  }

  // Change Password controllers & reactive states
  final TextEditingController currentPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final RxBool obscureCurrentPassword = true.obs;
  final RxBool obscureNewPassword = true.obs;
  final RxBool obscureConfirmPassword = true.obs;
  final RxBool isUpdatingPassword = false.obs;

  void toggleCurrentPasswordVisibility() {
    obscureCurrentPassword.value = !obscureCurrentPassword.value;
  }

  void toggleNewPasswordVisibility() {
    obscureNewPassword.value = !obscureNewPassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  String? validateCurrentPassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return TextString.currentPasswordRequiredError;
    }
    return null;
  }

  String? validateNewPassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return TextString.newPasswordRequiredError;
    }
    if (value.trim().length < 6) {
      return TextString.newPasswordLengthError;
    }
    return null;
  }

  String? validateConfirmNewPassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return TextString.confirmPasswordRequiredError;
    }
    if (value.trim() != newPasswordController.text.trim()) {
      return TextString.passwordMismatchError;
    }
    return null;
  }

  void onChangePasswordTap(BuildContext context) {
    context.push(Routes.settingChangePassword);
  }

  Future<void> updatePassword(
      BuildContext context,
      GlobalKey<FormState> formKey,
      ) async {
    if (isUpdatingPassword.value) return;
    if (!(formKey.currentState?.validate() ?? false)) return;

    isUpdatingPassword.value = true;
    try {
      await Future.delayed(const Duration(milliseconds: 400));

      currentPasswordController.clear();
      newPasswordController.clear();
      confirmPasswordController.clear();

      obscureCurrentPassword.value = true;
      obscureNewPassword.value = true;
      obscureConfirmPassword.value = true;

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(TextString.passwordUpdatedSuccess),
          ),
        );
        if (context.canPop()) {
          context.pop();
        } else if (Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      }
    } finally {
      isUpdatingPassword.value = false;
    }
  }

  final RxBool isLocationAllowed = true.obs;
  final RxBool isCameraAllowed = true.obs;
  final RxBool isPhotosFilesAllowed = true.obs;
  final RxBool isNotificationsPermissionAllowed = true.obs;

  void onPrivacySecurityTap(BuildContext context) {
    context.push(Routes.settingPrivacySecurity);
  }

  void onPrivacyPolicyTap(BuildContext context) {
    context.push(Routes.settingPrivacyPolicy);
  }

  void onAppPermissionsTap(BuildContext context) {
    context.push(Routes.settingAppPermission);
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


  Future<Permission> _resolveGalleryPermission() async {
    if (Platform.isAndroid) {
      // Android 13+ ke liye Permission.photos aur purane Android ke liye Permission.storage
      final photosStatus = await Permission.photos.status;
      if (photosStatus.isGranted || photosStatus.isLimited) {
        return Permission.photos;
      }
      return Permission.photos;
    }
    return Permission.photos;
  }

  Future<void> refreshPermissionStatuses() async {
    final locationStatus = await Permission.location.status;
    final cameraStatus = await Permission.camera.status;
    final galleryPermission = await _resolveGalleryPermission();
    final galleryStatus = await galleryPermission.status;
    final notificationStatus = await Permission.notification.status;

    isLocationAllowed.value =
        locationStatus.isGranted || locationStatus.isLimited;
    isCameraAllowed.value =
        cameraStatus.isGranted || cameraStatus.isLimited;
    isPhotosFilesAllowed.value =
        galleryStatus.isGranted || galleryStatus.isLimited;
    isNotificationsPermissionAllowed.value =
        notificationStatus.isGranted || notificationStatus.isLimited;
  }

  Future<void> onPermissionItemTap(
      BuildContext context,
      Permission permission,
      RxBool isAllowedRx,
      ) async {
    final currentStatus = await permission.status;
    if (currentStatus.isGranted || currentStatus.isLimited) {
      await openAppSettings();
      return;
    }
    if (currentStatus.isPermanentlyDenied || currentStatus.isRestricted) {
      await openAppSettings();
      return;
    }
    final result = await permission.request();
    isAllowedRx.value = result.isGranted || result.isLimited;

    if (result.isPermanentlyDenied) {
      await openAppSettings();
    }
  }
}