import 'package:cleaning_app/Resources/Colors.dart';
import 'package:cleaning_app/Resources/IconString.dart';
import 'package:cleaning_app/Resources/ImageString.dart';
import 'package:cleaning_app/Resources/TextString.dart';
import 'package:cleaning_app/Setting/SettingController.dart';
import 'package:cleaning_app/Sidebar/Sidebar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  final SettingController controller = Get.put(SettingController());

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      endDrawer: const Sidebar(),
      backgroundColor: AppColors.backgroundOfScreenColor,
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isTablet ? 1050 : double.infinity,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context, textTheme, isTablet),
                const SizedBox(height: 20),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isTablet ? 32 : 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionHeading(
                        TextString.preferencesCategory,
                        textTheme,
                        isTablet,
                      ),
                      const SizedBox(height: 10),
                      _buildPreferencesCard(context, textTheme, isTablet),
                      SizedBox(height: isTablet ? 24 : 20),
                      _buildSectionHeading(
                        TextString.securityCategory,
                        textTheme,
                        isTablet,
                      ),
                      const SizedBox(height: 10),
                      _buildSecurityCard(context, textTheme, isTablet),
                      SizedBox(height: isTablet ? 24 : 20),
                      _buildSectionHeading(
                        TextString.legalCategory,
                        textTheme,
                        isTablet,
                      ),
                      const SizedBox(height: 10),
                      _buildLegalCard(context, textTheme, isTablet),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// --------- Extra Widget --------------///

   // Header
  Widget _buildHeader(
      BuildContext context,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return Container(
      width: double.infinity,
      height: isTablet ? 220 : 160,
      padding: EdgeInsets.only(
        top: isTablet ? 60 : 50,
        left: isTablet ? 32 : 20,
        right: isTablet ? 32 : 20,
      ),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        image: DecorationImage(
          image: AssetImage(ImageString.homebackgroundScreen),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    TextString.settingsTitle,
                    style: textTheme.headlineLarge?.copyWith(
                      color: AppColors.whiteColor,
                      fontSize: isTablet ? 24 : 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    TextString.settingsSubtitle,
                    style: textTheme.titleSmall?.copyWith(
                      color: AppColors.whiteColor.withValues(alpha: 0.8),
                      fontSize: isTablet ? 14 : 12,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Obx(() {
                    return Stack(
                      children: [
                        IconButton(
                          icon: SvgPicture.asset(
                            IconString.notification,
                            width: isTablet ? 28 : 24,
                            height: isTablet ? 28 : 24,
                            colorFilter: const ColorFilter.mode(
                              AppColors.whiteColor,
                              BlendMode.srcIn,
                            ),
                          ),
                          onPressed: controller.onNotificationTap,
                        ),
                        if (controller.hasUnreadNotifications.value)
                          Positioned(
                            right: 11,
                            top: 11,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: AppColors.redColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                      ],
                    );
                  }),
                  Builder(
                    builder: (BuildContext innerContext) {
                      return IconButton(
                        icon: SvgPicture.asset(
                          IconString.menuIcon,
                          width: isTablet ? 28 : 24,
                          height: isTablet ? 28 : 24,
                          colorFilter: const ColorFilter.mode(
                            AppColors.whiteColor,
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {
                          Scaffold.of(innerContext).openEndDrawer();
                        },
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

   // Section Heading
  Widget _buildSectionHeading(
      String title,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return Text(
      title,
      style: textTheme.headlineLarge?.copyWith(
        fontWeight: FontWeight.bold,
        fontSize: isTablet ? 20 : 16,
        color: AppColors.blackColor,
      ),
    );
  }
    // Group Card
  Widget _buildGroupCard(
      bool isTablet, {
        required List<Widget> children,
      }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? 22 : 16,
        vertical: isTablet ? 16 : 12,
      ),
      decoration: BoxDecoration(
        color: AppColors.containerBackground,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackColor.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

   // Prefrences Card
  Widget _buildPreferencesCard(
      BuildContext context,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return _buildGroupCard(
      isTablet,
      children: [
        _buildSettingRow(
          context,
          textTheme,
          isTablet,
          svgPath: IconString.settingNotification,
          title: TextString.notificationsSettingTitle,
          subtitle: TextString.notificationsSettingSubtitle,
          onTap: () => controller.onNotificationsSettingTap(context),
        ),
        SizedBox(height: isTablet ? 18 : 14),
        Obx(() {
          return _buildSettingRow(
            context,
            textTheme,
            isTablet,
            svgPath: IconString.languageIcon, // Apne IconString ke exact name se match karein
            title: TextString.languageSettingTitle,
            subtitle: TextString.languageSettingSubtitle,
            trailingText: controller.selectedLanguage.value,
            onTap: () => controller.onLanguageTap(context, isTablet),
          );
        }),
      ],
    );
  }
 // Security Card
  Widget _buildSecurityCard(
      BuildContext context,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return _buildGroupCard(
      isTablet,
      children: [
        _buildSettingRow(
          context,
          textTheme,
          isTablet,
          svgPath: IconString.changePasswordIcon,
          title: TextString.changePasswordSettingTitle,
          subtitle: TextString.changePasswordSettingSubtitle,
          onTap: () => controller.onChangePasswordTap(context),
        ),
        SizedBox(height: isTablet ? 18 : 14),
        _buildSettingRow(
          context,
          textTheme,
          isTablet,
          svgPath: IconString.settingPrivacy,
          title: TextString.privacySecuritySettingTitle,
          subtitle: TextString.privacySecuritySettingSubtitle,
          onTap: () => controller.onPrivacySecurityTap(context),
        ),
      ],
    );
  }
  // Legal Card
  Widget _buildLegalCard(
      BuildContext context,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return _buildGroupCard(
      isTablet,
      children: [
        _buildSettingRow(
          context,
          textTheme,
          isTablet,
          svgPath: IconString.settingTerms,
          title: TextString.termsConditionsSettingTitle,
          subtitle: TextString.termsConditionsSettingSubtitle,
          onTap: () => controller.onTermsConditionsTap(context),
        ),
        SizedBox(height: isTablet ? 18 : 14),
        _buildSettingRow(
          context,
          textTheme,
          isTablet,
          svgPath: IconString.deleteAccountIcon,
          iconColor: AppColors.redColor,
          title: TextString.deleteAccountSettingTitle,
          subtitle: TextString.deleteAccountSettingSubtitle,
          onTap: () => controller.onDeleteAccountTap(context, isTablet),
        ),
      ],
    );
  }

   // SettingRow
  Widget _buildSettingRow(
      BuildContext context,
      TextTheme textTheme,
      bool isTablet, {
        required String svgPath,
        required String title,
        required String subtitle,
        required VoidCallback onTap,
        Color? iconColor,
        String? trailingText,
      }) {
    final Color activeIconColor = iconColor ?? AppColors.primaryColor;

    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              svgPath,
              width: isTablet ? 24 : 20,
              height: isTablet ? 24 : 20,
              colorFilter: ColorFilter.mode(
                activeIconColor,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: isTablet ? 16 : 14,
                      color: AppColors.blackColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: textTheme.titleSmall?.copyWith(
                      fontSize: isTablet ? 13 : 11,
                      color: AppColors.secondaryColor,
                    ),
                  ),
                ],
              ),
            ),
            if (trailingText != null) ...[
              const SizedBox(width: 8),
              Text(
                trailingText,
                style: textTheme.bodyMedium?.copyWith(
                  fontSize: isTablet ? 14 : 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blackColor,
                ),
              ),
            ],
            const SizedBox(width: 6),
            SvgPicture.asset(
              IconString.arrowRightIcon,
              width: isTablet ? 22 : 16,
              height: isTablet ? 22 : 16,
              colorFilter: const ColorFilter.mode(
                AppColors.primaryColor,
                BlendMode.srcIn,
              ),
            ),
          ],
        ),
      ),
    );
  }
}