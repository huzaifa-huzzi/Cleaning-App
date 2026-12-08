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

class SettingDelete extends StatefulWidget {
  const SettingDelete({super.key});

  @override
  State<SettingDelete> createState() => _SettingDeleteState();
}

class _SettingDeleteState extends State<SettingDelete> {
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
                        TextString.deleteYourAccountHeading,
                        textTheme,
                        isTablet,
                      ),
                      const SizedBox(height: 12),
                      _buildWarningCard(textTheme, isTablet),
                      SizedBox(height: isTablet ? 22 : 18),
                      _buildSectionHeading(
                        TextString.whyAreYouLeavingTitle,
                        textTheme,
                        isTablet,
                      ),
                      const SizedBox(height: 10),
                      _buildReasonInputCard(textTheme, isTablet),
                      SizedBox(height: isTablet ? 24 : 20),
                      _buildContinueDeleteButton(context, textTheme, isTablet),
                      SizedBox(height: isTablet ? 14 : 12),
                      _buildKeepAccountButton(context, textTheme, isTablet),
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

  /// ---------- Extra Widget--------------///

   // Build Header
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
                        TextString.deleteAccountScreenTitle,
                        style: textTheme.headlineLarge?.copyWith(
                          color: AppColors.whiteColor,
                          fontSize: isTablet ? 24 : 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        TextString.deleteAccountScreenSubtitle,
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

   // Warning Card
  Widget _buildWarningCard(TextTheme textTheme, bool isTablet) {
    final List<String> warningPoints = const [
      TextString.deleteWarningAcceptJobs,
      TextString.deleteWarningProfileRemoved,
      TextString.deleteWarningCommissionBookings,
      TextString.deleteWarningLegalRecords,
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? 22 : 16,
        vertical: isTablet ? 20 : 16,
      ),
      decoration: BoxDecoration(
        color: AppColors.containerBackground,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.primaryColor.withValues(alpha: 0.10),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackColor.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            TextString.beforeYouContinueTitle,
            style: textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: isTablet ? 17 : 15,
              color: AppColors.redColor,
            ),
          ),
          SizedBox(height: isTablet ? 14 : 12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: warningPoints.length,
            separatorBuilder: (_, __) => SizedBox(height: isTablet ? 14 : 12),
            itemBuilder: (context, index) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 1),
                    child: Icon(
                      Icons.error_outline_rounded,
                      size: isTablet ? 20 : 17,
                      color: AppColors.redColor,
                    ),
                  ),
                  SizedBox(width: isTablet ? 12 : 10),
                  Expanded(
                    child: Text(
                      warningPoints[index],
                      style: textTheme.titleSmall?.copyWith(
                        fontSize: isTablet ? 14 : 12.5,
                        color: AppColors.secondaryColor,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

   // Reason Input Card
  Widget _buildReasonInputCard(TextTheme textTheme, bool isTablet) {
    return Container(
      width: double.infinity,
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
      child: TextField(
        controller: controller.deleteAccountReasonController,
        maxLines: isTablet ? 5 : 4,
        cursorColor: AppColors.primaryColor,
        style: textTheme.bodyMedium?.copyWith(
          fontSize: isTablet ? 15 : 13.5,
          color: AppColors.blackColor,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.containerBackground,
          hintText: TextString.writeHereHintText,
          hintStyle: textTheme.titleSmall?.copyWith(
            fontSize: isTablet ? 14 : 12.5,
            color: AppColors.secondaryColor,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: isTablet ? 20 : 16,
            vertical: isTablet ? 16 : 14,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: AppColors.unselectedFilterColor.withValues(alpha: 0.5),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ),
    );
  }

   // Continue Delete Button
  Widget _buildContinueDeleteButton(
      BuildContext context,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return Obx(() {
      final bool loading = controller.isDeletingAccount.value;

      return SizedBox(
        width: double.infinity,
        height: isTablet ? 54 : 48,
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
              : () => controller.onContinueDeleteAccountTap(context, isTablet),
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
            TextString.continueToDeleteAccountButton,
            style: textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: isTablet ? 16 : 14,
              color: AppColors.whiteColor,
            ),
          ),
        ),
      );
    });
  }

   // Keep Account Button
  Widget _buildKeepAccountButton(
      BuildContext context,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return SizedBox(
      width: double.infinity,
      height: isTablet ? 54 : 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          foregroundColor: AppColors.whiteColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () => controller.onKeepAccountTap(context),
        child: Text(
          TextString.keepAccountButton,
          style: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: isTablet ? 16 : 14,
            color: AppColors.whiteColor,
          ),
        ),
      ),
    );
  }
}