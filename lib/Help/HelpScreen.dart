import 'package:cleaning_app/Help/HelpController.dart';
import 'package:cleaning_app/Resources/Colors.dart';
import 'package:cleaning_app/Resources/IconString.dart';
import 'package:cleaning_app/Resources/ImageString.dart';
import 'package:cleaning_app/Resources/TextString.dart';
import 'package:cleaning_app/Sidebar/Sidebar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';


class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  final HelpController controller = Get.put(HelpController());

  @override
  Widget build(BuildContext context) {
    final bool isTablet = MediaQuery.of(context).size.width >= 600;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundOfScreenColor,
      endDrawer: const Sidebar(),
      body: Column(
        children: [
          _buildHeader(context, textTheme, isTablet),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? 32 : 16,
                vertical: isTablet ? 24 : 16,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: isTablet ? 900 : double.infinity,
                  ),
                  child: isTablet
                      ? _buildTabletLayout(textTheme, isTablet)
                      : _buildMobileLayout(textTheme, isTablet),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

   /// ---------- Extra Widget --------------///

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
                    TextString.helpHeaderTitle,
                    style: textTheme.headlineLarge?.copyWith(
                      color: AppColors.whiteColor,
                      fontSize: isTablet ? 24 : 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    TextString.helpHeaderSubtitle,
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

   // Mobile Layout
  Widget _buildMobileLayout(TextTheme textTheme, bool isTablet) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(textTheme, TextString.helpTopicsTitle, isTablet),
        const SizedBox(height: 12),
        _buildHelpTopicsGroup(textTheme, isTablet,context),
        const SizedBox(height: 24),
        _buildSectionTitle(textTheme, TextString.needMoreHelpTitle, isTablet),
        const SizedBox(height: 12),
        _buildMoreHelpGroup(textTheme, isTablet,context),
      ],
    );
  }

   // Tablet Layout
  Widget _buildTabletLayout(TextTheme textTheme, bool isTablet) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle(textTheme, TextString.helpTopicsTitle, isTablet),
              const SizedBox(height: 12),
              _buildHelpTopicsGroup(textTheme, isTablet,context),
            ],
          ),
        ),
        const SizedBox(width: 24),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle(textTheme, TextString.needMoreHelpTitle, isTablet),
              const SizedBox(height: 12),
              _buildMoreHelpGroup(textTheme, isTablet,context),
            ],
          ),
        ),
      ],
    );
  }

   //Section Tile
  Widget _buildSectionTitle(
      TextTheme textTheme,
      String title,
      bool isTablet,
      ) {
    return Text(
      title,
      style: textTheme.headlineMedium?.copyWith(
        color: AppColors.blackColor,
        fontSize: isTablet ? 18 : 15,
        fontWeight: FontWeight.w700,
      ),
    );
  }

   // Help Topics
  Widget _buildHelpTopicsGroup(TextTheme textTheme, bool isTablet,BuildContext context) {
    return _buildCardContainer(
      isTablet: isTablet,
      children: [
        _buildTileItem(
          textTheme: textTheme,
          svgIcon: IconString.jobIcon,
          title: TextString.jobsBookingsTitle,
          subtitle: TextString.jobsBookingsSubtitle,
          isTablet: isTablet,
          onTap: () => controller.onJobsAndBookingsTap(context),
        ),
        _buildTileDivider(),
        _buildTileItem(
          textTheme: textTheme,
          svgIcon: IconString.earningScreenIcon,
          title: TextString.paymentCommissionTitle,
          subtitle: TextString.paymentCommissionSubtitle,
          isTablet: isTablet,
          onTap: () => controller.onPaymentAndCommissionTap(context),
        ),
        _buildTileDivider(),
        _buildTileItem(
          textTheme: textTheme,
          svgIcon: IconString.profileIcon,
          title: TextString.accountVerificationTitle,
          subtitle: TextString.accountVerificationSubtitle,
          isTablet: isTablet,
          onTap:() => controller.onAccountAndVerificationTap(context),
        ),
        _buildTileDivider(),
        _buildTileItem(
          textTheme: textTheme,
          svgIcon: IconString.technicalIcon,
          title: TextString.appTechnicalTitle,
          subtitle: TextString.appTechnicalSubtitle,
          isTablet: isTablet,
          onTap:() => controller.onAppAndTechnicalTap(context),
        ),
      ],
    );
  }

   // More Help Group
  Widget _buildMoreHelpGroup(TextTheme textTheme, bool isTablet,BuildContext context) {
    return _buildCardContainer(
      isTablet: isTablet,
      children: [
        _buildTileItem(
          textTheme: textTheme,
          svgIcon: IconString.contactSupportIcon,
          title: TextString.contactSupportTitle,
          subtitle: TextString.contactSupportSubtitle,
          isTablet: isTablet,
          onTap:() =>  controller.onContactSupportTap(context),
        ),
        _buildTileDivider(),
        _buildTileItem(
          textTheme: textTheme,
          svgIcon: IconString.mySupport,
          title: TextString.mySupportRequestsTitle,
          subtitle: TextString.mySupportRequestsSubtitle,
          isTablet: isTablet,
          onTap:() => controller.onMySupportRequestsTap(context),
        ),
      ],
    );
  }

   // tile Item
  Widget _buildTileItem({
    required TextTheme textTheme,
    required String svgIcon,
    required String title,
    required String subtitle,
    required bool isTablet,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isTablet ? 20 : 16,
          vertical: isTablet ? 18 : 14,
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              svgIcon,
              width: isTablet ? 24 : 20,
              height: isTablet ? 24 : 20,
              colorFilter: const ColorFilter.mode(
                AppColors.primaryColor,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: isTablet ? 18 : 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.blackColor,
                      fontSize: isTablet ? 16 : 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: textTheme.titleSmall?.copyWith(
                      color: AppColors.secondaryColor,
                      fontSize: isTablet ? 13 : 11.5,
                    ),
                  ),
                ],
              ),
            ),
            SvgPicture.asset(
              IconString.arrowRightIcon,
              width: isTablet ? 24 : 20,
              height: isTablet ? 24 : 20,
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

   // Card Container
  Widget _buildCardContainer({
    required bool isTablet,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.containerBackground,
        borderRadius: BorderRadius.circular(isTablet ? 20 : 16),
      ),
      child: Column(children: children),
    );
  }

   // Tile Divider
  Widget _buildTileDivider() {
    return const Divider(
      height: 1,
      thickness: 1,
      indent: 52,
      endIndent: 16,
      color: AppColors.backgroundOfScreenColor,
    );
  }
}