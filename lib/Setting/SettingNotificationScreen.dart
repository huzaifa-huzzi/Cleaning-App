import 'package:cleaning_app/Resources/Colors.dart';
import 'package:cleaning_app/Resources/IconString.dart';
import 'package:cleaning_app/Resources/ImageString.dart';
import 'package:cleaning_app/Resources/Routes.dart';
import 'package:cleaning_app/Resources/TextString.dart';
import 'package:cleaning_app/Setting/SettingController.dart';
import 'package:cleaning_app/Sidebar/Sidebar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class SettingNotificationScreen extends StatefulWidget {
  const SettingNotificationScreen({super.key});

  @override
  State<SettingNotificationScreen> createState() =>
      _SettingNotificationScreenState();
}

class _SettingNotificationScreenState extends State<SettingNotificationScreen> {
  final SettingController controller = Get.isRegistered<SettingController>()
      ? Get.find<SettingController>()
      : Get.put(SettingController());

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
                        TextString.jobNotificationsCategory,
                        textTheme,
                        isTablet,
                      ),
                      const SizedBox(height: 10),
                      _buildJobNotificationsCard(textTheme, isTablet),
                      SizedBox(height: isTablet ? 24 : 20),
                      _buildSectionHeading(
                        TextString.accountPaymentsCategory,
                        textTheme,
                        isTablet,
                      ),
                      const SizedBox(height: 10),
                      _buildAccountPaymentsCard(textTheme, isTablet),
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

  /// ------------ Extra Widget---------------///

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
        left: isTablet ? 24 : 14,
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
              Row(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.arrow_back,
                      color: AppColors.whiteColor,
                      size: isTablet ? 26 : 22,
                    ),
                    onPressed: () {
                      if (context.canPop()) {
                        context.pop();
                      } else if (Navigator.canPop(context)) {
                        Navigator.pop(context);
                      } else {
                        context.go(Routes.setting);
                      }
                    },
                  ),
                  const SizedBox(width: 4),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        TextString.notificationPreferencesTitle,
                        style: textTheme.headlineLarge?.copyWith(
                          color: AppColors.whiteColor,
                          fontSize: isTablet ? 24 : 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        TextString.notificationPreferencesSubtitle,
                        style: textTheme.titleSmall?.copyWith(
                          color: AppColors.whiteColor.withValues(alpha: 0.85),
                          fontSize: isTablet ? 14 : 12,
                        ),
                      ),
                    ],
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

   // Grouped Card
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

   // job Notification Card
  Widget _buildJobNotificationsCard(TextTheme textTheme, bool isTablet) {
    return Obx(() {
      return _buildGroupCard(
        isTablet,
        children: [
          _buildToggleRow(
            textTheme,
            isTablet,
            title: TextString.newJobRequestsTitle,
            subtitle: TextString.newJobRequestsSubtitle,
            value: controller.newJobRequestsEnabled.value,
            onChanged: controller.toggleNewJobRequests,
          ),
          SizedBox(height: isTablet ? 16 : 12),
          _buildToggleRow(
            textTheme,
            isTablet,
            title: TextString.bookingUpdatesTitle,
            subtitle: TextString.bookingUpdatesSubtitle,
            value: controller.bookingUpdatesEnabled.value,
            onChanged: controller.toggleBookingUpdates,
          ),
          SizedBox(height: isTablet ? 16 : 12),
          _buildToggleRow(
            textTheme,
            isTablet,
            title: TextString.bookingRemindersTitle,
            subtitle: TextString.bookingRemindersSubtitle,
            value: controller.bookingRemindersEnabled.value,
            onChanged: controller.toggleBookingReminders,
          ),
        ],
      );
    });
  }

   // Account payment card
  Widget _buildAccountPaymentsCard(TextTheme textTheme, bool isTablet) {
    return Obx(() {
      return _buildGroupCard(
        isTablet,
        children: [
          _buildToggleRow(
            textTheme,
            isTablet,
            title: TextString.paymentUpdatesTitle,
            subtitle: TextString.paymentUpdatesSubtitle,
            value: controller.paymentUpdatesEnabled.value,
            onChanged: controller.togglePaymentUpdates,
          ),
          SizedBox(height: isTablet ? 16 : 12),
          _buildToggleRow(
            textTheme,
            isTablet,
            title: TextString.verificationUpdatesTitle,
            subtitle: TextString.verificationUpdatesSubtitle,
            value: controller.verificationUpdatesEnabled.value,
            onChanged: controller.toggleVerificationUpdates,
          ),
          SizedBox(height: isTablet ? 16 : 12),
          _buildToggleRow(
            textTheme,
            isTablet,
            title: TextString.announcementsTitle,
            subtitle: TextString.announcementsSubtitle,
            value: controller.announcementsEnabled.value,
            onChanged: controller.toggleAnnouncements,
          ),
        ],
      );
    });
  }

   // Toggle Row
  Widget _buildToggleRow(
      TextTheme textTheme,
      bool isTablet, {
        required String title,
        required String subtitle,
        required bool value,
        required ValueChanged<bool> onChanged,
      }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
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
        const SizedBox(width: 12),
        Transform.scale(
          scale: isTablet ? 0.95 : 0.85,
          child: Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppColors.whiteColor,
            activeTrackColor: AppColors.primaryColor,
            inactiveThumbColor: AppColors.whiteColor,
            inactiveTrackColor: AppColors.inactiveThumbColor,
            trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
          ),
        ),
      ],
    );
  }
}