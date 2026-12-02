import 'package:cleaning_app/Resources/Colors.dart';
import 'package:cleaning_app/Resources/IconString.dart';
import 'package:cleaning_app/Resources/ImageString.dart';
import 'package:cleaning_app/Resources/TextString.dart';
import 'package:cleaning_app/Sidebar/Sidebar.dart';
import 'package:cleaning_app/Tutorial/TutorialController.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class TutorialScreen extends StatefulWidget {
  const TutorialScreen({super.key});

  @override
  State<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends State<TutorialScreen> {
  final TutorialController controller = Get.put(TutorialController());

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
                  child: Text(
                    TextString.learnHowToWorkTitle,
                    style: textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: isTablet ? 22 : 17,
                      color: AppColors.blackColor,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isTablet ? 32 : 20),
                  child: _buildTutorialCard(context, textTheme, isTablet),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ------------- Extra Widget -----------------///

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
                    TextString.tutorialGuidelinesTitle,
                    style: textTheme.headlineLarge?.copyWith(
                      color: AppColors.whiteColor,
                      fontSize: isTablet ? 24 : 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    TextString.tutorialGuidelinesSubtitle,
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

   // Tutorial Card
  Widget _buildTutorialCard(
      BuildContext context,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 22 : 16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() {
            final bool completed = controller.isTutorialCompleted.value;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(
                    Icons.check_circle_outline,
                    size: isTablet ? 22 : 18,
                    color: AppColors.mainGreenColor,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        TextString.tutorialCompletedTitle,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: isTablet ? 16 : 14,
                          color: AppColors.blackColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        TextString.tutorialCompletedSubtitle,
                        style: textTheme.titleSmall?.copyWith(
                          fontSize: isTablet ? 13 : 11,
                          color: AppColors.secondaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                if (completed)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: isTablet ? 12 : 10,
                      vertical: isTablet ? 4 : 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.mainGreenColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      TextString.approvedBadge,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.whiteColor,
                        fontSize: isTablet ? 12 : 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            );
          }),
          SizedBox(height: isTablet ? 20 : 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Icon(
                  Icons.play_circle_outline,
                  size: isTablet ? 22 : 18,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      TextString.watchTutorialAgainTitle,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: isTablet ? 16 : 14,
                        color: AppColors.blackColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      TextString.watchTutorialAgainSubtitle,
                      style: textTheme.titleSmall?.copyWith(
                        fontSize: isTablet ? 13 : 11,
                        color: AppColors.secondaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: isTablet ? 20 : 16),
          SizedBox(
            width: double.infinity,
            height: isTablet ? 48 : 44,
            child: Obx(() {
              return ElevatedButton(
                onPressed: controller.isOpeningTutorial.value
                    ? null
                    : () => controller.openTutorialAgain(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: AppColors.whiteColor,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: controller.isOpeningTutorial.value
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.whiteColor,
                  ),
                )
                    : Text(
                  TextString.clickHereToWatchAgainButton,
                  style: textTheme.labelLarge?.copyWith(
                    color: AppColors.whiteColor,
                    fontSize: isTablet ? 15 : 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}