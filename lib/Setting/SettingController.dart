import 'package:cleaning_app/Authentication/AuthenticationController.dart';
import 'package:cleaning_app/Resources/Colors.dart';
import 'package:cleaning_app/Resources/ImageString.dart';
import 'package:cleaning_app/Resources/Routes.dart';
import 'package:cleaning_app/Resources/TextString.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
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
    context.push(Routes.settingTermsAndCondition);
  }

  void onDeleteAccountTap(BuildContext context, bool isTablet) {
       context.push(Routes.settingDelete);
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

  final TextEditingController deleteAccountReasonController =
  TextEditingController();
  final RxBool isDeletingAccount = false.obs;

  void onKeepAccountTap(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      context.go(Routes.setting);
    }
  }

  Future<void> onContinueDeleteAccountTap(
      BuildContext context,
      bool isTablet,
      ) async {
    showConfirmAccountDeletionDialog(context, isTablet: isTablet);
  }
  final RxString selectedCountryName = 'Australia'.obs;
  final RxString selectedCode = '+61'.obs;
  final RxBool isLoadingCountries = false.obs;
  final TextEditingController deletePhoneController = TextEditingController();
  final TextEditingController deleteOtpController = TextEditingController();
  final TextEditingController countrySearchController = TextEditingController();

  final RxList<Country> countryList = <Country>[
    Country(name: 'Afghanistan', phoneCode: '93', countryCode: 'AF'),
    Country(name: 'Albania', phoneCode: '355', countryCode: 'AL'),
    Country(name: 'Algeria', phoneCode: '213', countryCode: 'DZ'),
    Country(name: 'Andorra', phoneCode: '376', countryCode: 'AD'),
    Country(name: 'Angola', phoneCode: '244', countryCode: 'AO'),
    Country(name: 'Argentina', phoneCode: '54', countryCode: 'AR'),
    Country(name: 'Armenia', phoneCode: '374', countryCode: 'AM'),
    Country(name: 'Australia', phoneCode: '61', countryCode: 'AU'),
    Country(name: 'Austria', phoneCode: '43', countryCode: 'AT'),
    Country(name: 'Azerbaijan', phoneCode: '994', countryCode: 'AZ'),
    Country(name: 'Bahrain', phoneCode: '973', countryCode: 'BH'),
    Country(name: 'Bangladesh', phoneCode: '880', countryCode: 'BD'),
    Country(name: 'Belarus', phoneCode: '375', countryCode: 'BY'),
    Country(name: 'Belgium', phoneCode: '32', countryCode: 'BE'),
    Country(name: 'Belize', phoneCode: '501', countryCode: 'BZ'),
    Country(name: 'Benin', phoneCode: '229', countryCode: 'BJ'),
    Country(name: 'Bhutan', phoneCode: '975', countryCode: 'BT'),
    Country(name: 'Bolivia', phoneCode: '591', countryCode: 'BO'),
    Country(name: 'Bosnia and Herzegovina', phoneCode: '387', countryCode: 'BA'),
    Country(name: 'Botswana', phoneCode: '267', countryCode: 'BW'),
    Country(name: 'Brazil', phoneCode: '55', countryCode: 'BR'),
    Country(name: 'Brunei', phoneCode: '673', countryCode: 'BN'),
    Country(name: 'Bulgaria', phoneCode: '359', countryCode: 'BG'),
    Country(name: 'Burkina Faso', phoneCode: '226', countryCode: 'BF'),
    Country(name: 'Burundi', phoneCode: '257', countryCode: 'BI'),
    Country(name: 'Cambodia', phoneCode: '855', countryCode: 'KH'),
    Country(name: 'Cameroon', phoneCode: '237', countryCode: 'CM'),
    Country(name: 'Canada', phoneCode: '1', countryCode: 'CA'),
    Country(name: 'Chad', phoneCode: '235', countryCode: 'TD'),
    Country(name: 'Chile', phoneCode: '56', countryCode: 'CL'),
    Country(name: 'China', phoneCode: '86', countryCode: 'CN'),
    Country(name: 'Colombia', phoneCode: '57', countryCode: 'CO'),
    Country(name: 'Congo', phoneCode: '242', countryCode: 'CG'),
    Country(name: 'Costa Rica', phoneCode: '506', countryCode: 'CR'),
    Country(name: 'Croatia', phoneCode: '385', countryCode: 'HR'),
    Country(name: 'Cuba', phoneCode: '53', countryCode: 'CU'),
    Country(name: 'Cyprus', phoneCode: '357', countryCode: 'CY'),
    Country(name: 'Czech Republic', phoneCode: '420', countryCode: 'CZ'),
    Country(name: 'Denmark', phoneCode: '45', countryCode: 'DK'),
    Country(name: 'Djibouti', phoneCode: '253', countryCode: 'DJ'),
    Country(name: 'Dominican Republic', phoneCode: '1', countryCode: 'DO'),
    Country(name: 'Ecuador', phoneCode: '593', countryCode: 'EC'),
    Country(name: 'Egypt', phoneCode: '20', countryCode: 'EG'),
    Country(name: 'El Salvador', phoneCode: '503', countryCode: 'SV'),
    Country(name: 'Estonia', phoneCode: '372', countryCode: 'EE'),
    Country(name: 'Ethiopia', phoneCode: '251', countryCode: 'ET'),
    Country(name: 'Fiji', phoneCode: '679', countryCode: 'FJ'),
    Country(name: 'Finland', phoneCode: '358', countryCode: 'FI'),
    Country(name: 'France', phoneCode: '33', countryCode: 'FR'),
    Country(name: 'Gabon', phoneCode: '241', countryCode: 'GA'),
    Country(name: 'Gambia', phoneCode: '220', countryCode: 'GM'),
    Country(name: 'Georgia', phoneCode: '995', countryCode: 'GE'),
    Country(name: 'Germany', phoneCode: '49', countryCode: 'DE'),
    Country(name: 'Ghana', phoneCode: '233', countryCode: 'GH'),
    Country(name: 'Greece', phoneCode: '30', countryCode: 'GR'),
    Country(name: 'Guatemala', phoneCode: '502', countryCode: 'GT'),
    Country(name: 'Honduras', phoneCode: '504', countryCode: 'HN'),
    Country(name: 'Hong Kong', phoneCode: '852', countryCode: 'HK'),
    Country(name: 'Hungary', phoneCode: '36', countryCode: 'HU'),
    Country(name: 'Iceland', phoneCode: '354', countryCode: 'IS'),
    Country(name: 'India', phoneCode: '91', countryCode: 'IN'),
    Country(name: 'Indonesia', phoneCode: '62', countryCode: 'ID'),
    Country(name: 'Iran', phoneCode: '98', countryCode: 'IR'),
    Country(name: 'Iraq', phoneCode: '964', countryCode: 'IQ'),
    Country(name: 'Ireland', phoneCode: '353', countryCode: 'IE'),
    Country(name: 'Israel', phoneCode: '972', countryCode: 'IL'),
    Country(name: 'Italy', phoneCode: '39', countryCode: 'IT'),
    Country(name: 'Jamaica', phoneCode: '1', countryCode: 'JM'),
    Country(name: 'Japan', phoneCode: '81', countryCode: 'JP'),
    Country(name: 'Jordan', phoneCode: '962', countryCode: 'JO'),
    Country(name: 'Kazakhstan', phoneCode: '7', countryCode: 'KZ'),
    Country(name: 'Kenya', phoneCode: '254', countryCode: 'KE'),
    Country(name: 'Kuwait', phoneCode: '965', countryCode: 'KW'),
    Country(name: 'Kyrgyzstan', phoneCode: '996', countryCode: 'KG'),
    Country(name: 'Latvia', phoneCode: '371', countryCode: 'LV'),
    Country(name: 'Lebanon', phoneCode: '961', countryCode: 'LB'),
    Country(name: 'Libya', phoneCode: '218', countryCode: 'LY'),
    Country(name: 'Lithuania', phoneCode: '370', countryCode: 'LT'),
    Country(name: 'Luxembourg', phoneCode: '352', countryCode: 'LU'),
    Country(name: 'Malaysia', phoneCode: '60', countryCode: 'MY'),
    Country(name: 'Maldives', phoneCode: '960', countryCode: 'MV'),
    Country(name: 'Malta', phoneCode: '356', countryCode: 'MT'),
    Country(name: 'Mauritius', phoneCode: '230', countryCode: 'MU'),
    Country(name: 'Mexico', phoneCode: '52', countryCode: 'MX'),
    Country(name: 'Monaco', phoneCode: '377', countryCode: 'MC'),
    Country(name: 'Mongolia', phoneCode: '976', countryCode: 'MN'),
    Country(name: 'Morocco', phoneCode: '212', countryCode: 'MA'),
    Country(name: 'Nepal', phoneCode: '977', countryCode: 'NP'),
    Country(name: 'Netherlands', phoneCode: '31', countryCode: 'NL'),
    Country(name: 'New Zealand', phoneCode: '64', countryCode: 'NZ'),
    Country(name: 'Nigeria', phoneCode: '234', countryCode: 'NG'),
    Country(name: 'Norway', phoneCode: '47', countryCode: 'NO'),
    Country(name: 'Oman', phoneCode: '968', countryCode: 'OM'),
    Country(name: 'Pakistan', phoneCode: '92', countryCode: 'PK'),
    Country(name: 'Palestine', phoneCode: '970', countryCode: 'PS'),
    Country(name: 'Panama', phoneCode: '507', countryCode: 'PA'),
    Country(name: 'Paraguay', phoneCode: '595', countryCode: 'PY'),
    Country(name: 'Peru', phoneCode: '51', countryCode: 'PE'),
    Country(name: 'Philippines', phoneCode: '63', countryCode: 'PH'),
    Country(name: 'Poland', phoneCode: '48', countryCode: 'PL'),
    Country(name: 'Portugal', phoneCode: '351', countryCode: 'PT'),
    Country(name: 'Qatar', phoneCode: '974', countryCode: 'QA'),
    Country(name: 'Romania', phoneCode: '40', countryCode: 'RO'),
    Country(name: 'Russia', phoneCode: '7', countryCode: 'RU'),
    Country(name: 'Saudi Arabia', phoneCode: '966', countryCode: 'SA'),
    Country(name: 'Senegal', phoneCode: '221', countryCode: 'SN'),
    Country(name: 'Serbia', phoneCode: '381', countryCode: 'RS'),
    Country(name: 'Singapore', phoneCode: '65', countryCode: 'SG'),
    Country(name: 'Slovakia', phoneCode: '421', countryCode: 'SK'),
    Country(name: 'Slovenia', phoneCode: '386', countryCode: 'SI'),
    Country(name: 'South Africa', phoneCode: '27', countryCode: 'ZA'),
    Country(name: 'South Korea', phoneCode: '82', countryCode: 'KR'),
    Country(name: 'Spain', phoneCode: '34', countryCode: 'ES'),
    Country(name: 'Sri Lanka', phoneCode: '94', countryCode: 'LK'),
    Country(name: 'Sudan', phoneCode: '249', countryCode: 'SD'),
    Country(name: 'Sweden', phoneCode: '46', countryCode: 'SE'),
    Country(name: 'Switzerland', phoneCode: '41', countryCode: 'CH'),
    Country(name: 'Syria', phoneCode: '963', countryCode: 'SY'),
    Country(name: 'Taiwan', phoneCode: '886', countryCode: 'TW'),
    Country(name: 'Tanzania', phoneCode: '255', countryCode: 'TZ'),
    Country(name: 'Thailand', phoneCode: '66', countryCode: 'TH'),
    Country(name: 'Tunisia', phoneCode: '216', countryCode: 'TN'),
    Country(name: 'Turkey', phoneCode: '90', countryCode: 'TR'),
    Country(name: 'Uganda', phoneCode: '256', countryCode: 'UG'),
    Country(name: 'Ukraine', phoneCode: '380', countryCode: 'UA'),
    Country(name: 'United Arab Emirates', phoneCode: '971', countryCode: 'AE'),
    Country(name: 'United Kingdom', phoneCode: '44', countryCode: 'GB'),
    Country(name: 'United States', phoneCode: '1', countryCode: 'US'),
    Country(name: 'Uruguay', phoneCode: '598', countryCode: 'UY'),
    Country(name: 'Uzbekistan', phoneCode: '998', countryCode: 'UZ'),
    Country(name: 'Venezuela', phoneCode: '58', countryCode: 'VE'),
    Country(name: 'Vietnam', phoneCode: '84', countryCode: 'VN'),
    Country(name: 'Yemen', phoneCode: '967', countryCode: 'YE'),
    Country(name: 'Zambia', phoneCode: '260', countryCode: 'ZM'),
    Country(name: 'Zimbabwe', phoneCode: '263', countryCode: 'ZW'),
  ].obs;

  String getCountryFlagEmoji(String countryCode) {
    return countryCode.toUpperCase().replaceAllMapped(
      RegExp(r'[A-Z]'),
          (match) => String.fromCharCode(match.group(0)!.codeUnitAt(0) + 127397),
    );
  }

  Widget buildCountryFlagWidget(String countryCode, {double fontSize = 20}) {
    return Text(
      getCountryFlagEmoji(countryCode),
      style: TextStyle(fontSize: fontSize),
    );
  }

  Widget buildCountrySearchField(
      BuildContext context,
      TextEditingController searchCtrl,
      ) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(12),
      child: TextFormField(
        cursorColor: AppColors.blackColor,
        controller: searchCtrl,
        style: textTheme.bodyMedium,
        decoration: InputDecoration(
          isDense: true,
          fillColor: AppColors.backgroundOfScreenColor,
          filled: true,
          hintText: TextString.searchHintText,
          hintStyle: textTheme.titleLarge,
          prefixIcon: const Icon(
            Icons.search,
            size: 18,
            color: AppColors.primaryColor,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: AppColors.primaryColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: AppColors.primaryColor),
          ),
        ),
      ),
    );
  }

  Widget buildPhoneNumberWithCountryField(
      BuildContext context, {
        required bool isTablet,
      }) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          TextString.phoneNumberLabel,
          style: textTheme.titleMedium?.copyWith(
            fontSize: isTablet ? 15 : 13,
            fontWeight: FontWeight.w600,
            color: AppColors.blackColor,
          ),
        ),
        const SizedBox(height: 6),
        Obx(() {
          if (isLoadingCountries.value) {
            return const SizedBox(
              height: 48,
              child: Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColors.primaryColor,
                  ),
                ),
              ),
            );
          }

          final List<Country> countries = countryList;

          return TextFormField(
            controller: deletePhoneController,
            keyboardType: TextInputType.phone,
            style: textTheme.bodyMedium?.copyWith(
              fontSize: isTablet ? 15 : 13.5,
              color: AppColors.blackColor,
            ),
            cursorColor: AppColors.blackColor,
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.whiteColor,
              hintText: selectedCode.value,
              hintStyle: textTheme.titleSmall?.copyWith(
                fontSize: isTablet ? 14 : 13,
                color: AppColors.secondaryColor,
              ),
              prefixIcon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonHideUnderline(
                      child: DropdownButton2<Country>(
                        isExpanded: false,
                        value: countries.firstWhere(
                              (c) => c.name == selectedCountryName.value,
                          orElse: () => countries.firstWhere(
                                (c) => c.name == 'Australia',
                          ),
                        ),
                        selectedItemBuilder: (context) {
                          return countries.map((Country country) {
                            return Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                buildCountryFlagWidget(
                                  country.countryCode,
                                  fontSize: isTablet ? 22 : 20,
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  size: 18,
                                  color: AppColors.blackColor,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  '+${country.phoneCode}',
                                  style: textTheme.titleSmall?.copyWith(
                                    color: AppColors.secondaryColor,
                                    fontWeight: FontWeight.w500,
                                    fontSize: isTablet ? 14 : 12.5,
                                  ),
                                ),
                              ],
                            );
                          }).toList();
                        },
                        items: countries.map((Country country) {
                          return DropdownMenuItem<Country>(
                            value: country,
                            child: Row(
                              children: [
                                buildCountryFlagWidget(country.countryCode),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    country.name,
                                    style: textTheme.bodyMedium,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '+${country.phoneCode}',
                                  style: textTheme.titleMedium,
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (Country? value) {
                          if (value != null) {
                            selectedCountryName.value = value.name;
                            selectedCode.value = '+${value.phoneCode}';
                          }
                        },
                        buttonStyleData: const ButtonStyleData(
                          height: 48,
                          padding: EdgeInsets.zero,
                        ),
                        iconStyleData: const IconStyleData(
                          icon: SizedBox.shrink(),
                        ),
                        dropdownStyleData: DropdownStyleData(
                          maxHeight: 350,
                          width: 260,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: AppColors.whiteColor,
                          ),
                          offset: const Offset(0, -5),
                        ),
                        dropdownSearchData: DropdownSearchData(
                          searchController: countrySearchController,
                          searchInnerWidgetHeight: 50,
                          searchInnerWidget: buildCountrySearchField(
                            context,
                            countrySearchController,
                          ),
                          searchMatchFn: (item, searchValue) {
                            return item.value!.name
                                .toLowerCase()
                                .contains(searchValue.toLowerCase()) ||
                                item.value!.phoneCode
                                    .contains(searchValue);
                          },
                        ),
                        onMenuStateChange: (isOpen) {
                          if (!isOpen) {
                            countrySearchController.clear();
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: AppColors.unselectedFilterColor.withValues(alpha: 0.6),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: AppColors.unselectedFilterColor.withValues(alpha: 0.6),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.primaryColor),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 13,
              ),
            ),
          );
        }),
      ],
    );
  }

  Future<void> confirmDeletionRequest(
      BuildContext context,
      BuildContext dialogContext,
      ) async {
    if (isDeletingAccount.value) return;

    isDeletingAccount.value = true;
    try {
      await Future.delayed(const Duration(milliseconds: 400));

      deletePhoneController.clear();
      deleteOtpController.clear();
      deleteAccountReasonController.clear();

      if (dialogContext.mounted) {
        Navigator.of(dialogContext).pop();
      }
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(TextString.deleteAccountSettingSubtitle),
          ),
        );
      }
    } finally {
      isDeletingAccount.value = false;
    }
  }

  void showConfirmAccountDeletionDialog(
      BuildContext context, {
        required bool isTablet,
      }) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        final textTheme = Theme.of(dialogContext).textTheme;

        return Dialog(
          insetPadding: EdgeInsets.symmetric(
            horizontal: isTablet ? 120 : 20,
            vertical: 24,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: AppColors.containerBackground,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(isTablet ? 28 : 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: isTablet ? 80 : 70,
                  height: isTablet ? 80 : 70,
                  child: Image.asset(
                    ImageString.bookingDone,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  TextString.confirmAccountDeletionTitle,
                  style: textTheme.headlineLarge?.copyWith(
                    fontSize: isTablet ? 22 : 19,
                    fontWeight: FontWeight.bold,
                    color: AppColors.blackColor,
                    height: 1.2,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  TextString.confirmAccountDeletionSubtitle,
                  style: textTheme.titleSmall?.copyWith(
                    fontSize: isTablet ? 14 : 12.5,
                    color: AppColors.secondaryColor,
                    height: 1.35,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                buildPhoneNumberWithCountryField(
                  dialogContext,
                  isTablet: isTablet,
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    TextString.verificationCodeLabel,
                    style: textTheme.titleMedium?.copyWith(
                      fontSize: isTablet ? 15 : 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackColor,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: deleteOtpController,
                  keyboardType: TextInputType.number,
                  style: textTheme.bodyMedium?.copyWith(
                    fontSize: isTablet ? 15 : 13.5,
                    color: AppColors.blackColor,
                  ),
                  cursorColor: AppColors.blackColor,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.whiteColor,
                    hintText: TextString.verificationCodeHint,
                    hintStyle: textTheme.titleSmall?.copyWith(
                      fontSize: isTablet ? 14 : 12.5,
                      color: AppColors.secondaryColor,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: AppColors.unselectedFilterColor
                            .withValues(alpha: 0.6),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: AppColors.unselectedFilterColor
                            .withValues(alpha: 0.6),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AppColors.primaryColor,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 13,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Obx(() {
                  final bool loading = isDeletingAccount.value;

                  return SizedBox(
                    width: double.infinity,
                    height: isTablet ? 52 : 46,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.redColor,
                        foregroundColor: AppColors.whiteColor,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: loading
                          ? null
                          : () => confirmDeletionRequest(
                        context,
                        dialogContext,
                      ),
                      child: loading
                          ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2,
                          color: AppColors.whiteColor,
                        ),
                      )
                          : Text(
                        TextString.confirmDeletionRequestButton,
                        style: textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: isTablet ? 15 : 13.5,
                          color: AppColors.whiteColor,
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: isTablet ? 52 : 46,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      foregroundColor: AppColors.whiteColor,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => Navigator.of(dialogContext).pop(),
                    child: Text(
                      TextString.goBackButton,
                      style: textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: isTablet ? 15 : 13.5,
                        color: AppColors.whiteColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}