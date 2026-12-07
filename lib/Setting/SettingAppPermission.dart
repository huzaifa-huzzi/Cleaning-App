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
import 'package:permission_handler/permission_handler.dart';

class SettingAppPermission extends StatefulWidget {
  const SettingAppPermission({super.key});

  @override
  State<SettingAppPermission> createState() => _SettingAppPermissionState();
}

class _SettingAppPermissionState extends State<SettingAppPermission>
    with WidgetsBindingObserver {
  final SettingController controller = Get.isRegistered<SettingController>()
      ? Get.find<SettingController>()
      : Get.put(SettingController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    controller.refreshPermissionStatuses();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      controller.refreshPermissionStatuses();
    }
  }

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
                        TextString.devicePermissionsTitle,
                        textTheme,
                        isTablet,
                      ),
                      const SizedBox(height: 12),
                      _buildPermissionsCard(context, textTheme, isTablet),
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

  /// ---------- Extra Widget ------------///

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
                        TextString.appPermissionScreenTitle,
                        style: textTheme.headlineLarge?.copyWith(
                          color: AppColors.whiteColor,
                          fontSize: isTablet ? 24 : 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        TextString.appPermissionScreenSubtitle,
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

  // Permission Card
  Widget _buildPermissionsCard(
      BuildContext context,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? 24 : 18,
        vertical: isTablet ? 22 : 18,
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
        children: [
          _buildPermissionItem(
            context: context,
            textTheme: textTheme,
            isTablet: isTablet,
            svgPath: IconString.locationIcon,
            fallbackIcon: Icons.my_location_rounded,
            title: TextString.permissionLocationTitle,
            subtitle: TextString.permissionLocationSubtitle,
            permission: Permission.location,
            isAllowedRx: controller.isLocationAllowed,
          ),
          SizedBox(height: isTablet ? 22 : 18),
          _buildPermissionItem(
            context: context,
            textTheme: textTheme,
            isTablet: isTablet,
            svgPath: IconString.cameraIcon,
            fallbackIcon: Icons.camera_alt_outlined,
            title: TextString.permissionCameraTitle,
            subtitle: TextString.permissionCameraSubtitle,
            permission: Permission.camera,
            isAllowedRx: controller.isCameraAllowed,
          ),
          SizedBox(height: isTablet ? 22 : 18),
          _buildPermissionItem(
            context: context,
            textTheme: textTheme,
            isTablet: isTablet,
            svgPath: IconString.galleryIcon,
            fallbackIcon: Icons.photo_library_outlined,
            title: TextString.permissionPhotosFilesTitle,
            subtitle: TextString.permissionPhotosFilesSubtitle,
            permission: Permission.photos,
            isAllowedRx: controller.isPhotosFilesAllowed,
          ),
          SizedBox(height: isTablet ? 22 : 18),
          _buildPermissionItem(
            context: context,
            textTheme: textTheme,
            isTablet: isTablet,
            svgPath: IconString.notification,
            fallbackIcon: Icons.notifications_none_rounded,
            title: TextString.permissionNotificationsTitle,
            subtitle: TextString.permissionNotificationsSubtitle,
            permission: Permission.notification,
            isAllowedRx: controller.isNotificationsPermissionAllowed,
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionItem({
    required BuildContext context,
    required TextTheme textTheme,
    required bool isTablet,
    required String svgPath,
    required IconData fallbackIcon,
    required String title,
    required String subtitle,
    required Permission permission,
    required RxBool isAllowedRx,
  }) {
    final double iconSize = isTablet ? 24 : 20;

    return Obx(() {
      final bool isAllowed = isAllowedRx.value;

      return InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => controller.onPermissionItemTap(
          context,
          permission,
          isAllowedRx,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: SvgPicture.asset(
                svgPath,
                width: iconSize,
                height: iconSize,
                colorFilter: const ColorFilter.mode(
                  AppColors.primaryColor,
                  BlendMode.srcIn,
                ),
                placeholderBuilder: (_) => Icon(
                  fallbackIcon,
                  size: iconSize,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
            SizedBox(width: isTablet ? 16 : 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: isTablet ? 17 : 15,
                      color: AppColors.blackColor,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: textTheme.titleSmall?.copyWith(
                      fontSize: isTablet ? 14 : 12.5,
                      color: AppColors.secondaryColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isAllowed
                        ? TextString.permissionAllowedText
                        : TextString.permissionDeniedText,
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: isTablet ? 13.5 : 12,
                      color: isAllowed
                          ? AppColors.mainGreenColor
                          : AppColors.redColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: SvgPicture.asset(
                IconString.arrowRightIcon,
                width: isTablet ? 24 : 20,
                height: isTablet ? 24 : 20,
                colorFilter: const ColorFilter.mode(
                  AppColors.primaryColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}