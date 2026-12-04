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

class SettingChangePassword extends StatefulWidget {
  const SettingChangePassword({super.key});

  @override
  State<SettingChangePassword> createState() => _SettingChangePasswordState();
}

class _SettingChangePasswordState extends State<SettingChangePassword> {
  final SettingController controller = Get.isRegistered<SettingController>()
      ? Get.find<SettingController>()
      : Get.put(SettingController());

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      endDrawer: const Sidebar(),
      backgroundColor: AppColors.whiteColor,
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
                      Text(
                        TextString.changePasswordSectionHeading,
                        style: textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: isTablet ? 20 : 16,
                          color: AppColors.blackColor,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildChangePasswordCard(context, textTheme, isTablet),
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

  /// ---------- Extra Widget ---------------///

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
                        TextString.changePasswordScreenTitle,
                        style: textTheme.headlineLarge?.copyWith(
                          color: AppColors.whiteColor,
                          fontSize: isTablet ? 24 : 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        TextString.changePasswordScreenSubtitle,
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

   // ChangePassword Card
  Widget _buildChangePasswordCard(
      BuildContext context,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 24 : 16),
      decoration: BoxDecoration(
        color: AppColors.containerBackground,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackColor.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              return _buildPasswordField(
                context,
                textTheme,
                isTablet,
                label: TextString.currentPasswordLabel,
                hint: TextString.currentPasswordHint,
                textController: controller.currentPasswordController,
                obscureText: controller.obscureCurrentPassword.value,
                onToggleVisibility: controller.toggleCurrentPasswordVisibility,
                validator: controller.validateCurrentPassword,
              );
            }),
            SizedBox(height: isTablet ? 18 : 14),
            Obx(() {
              return _buildPasswordField(
                context,
                textTheme,
                isTablet,
                label: TextString.newPasswordLabel,
                hint: TextString.newPasswordHint,
                textController: controller.newPasswordController,
                obscureText: controller.obscureNewPassword.value,
                onToggleVisibility: controller.toggleNewPasswordVisibility,
                validator: controller.validateNewPassword,
              );
            }),
            SizedBox(height: isTablet ? 18 : 14),
            Obx(() {
              return _buildPasswordField(
                context,
                textTheme,
                isTablet,
                label: TextString.confirmNewPasswordLabel,
                hint: TextString.confirmNewPasswordHint,
                textController: controller.confirmPasswordController,
                obscureText: controller.obscureConfirmPassword.value,
                onToggleVisibility: controller.toggleConfirmPasswordVisibility,
                validator: controller.validateConfirmNewPassword,
              );
            }),
            SizedBox(height: isTablet ? 22 : 18),
            SizedBox(
              width: double.infinity,
              height: isTablet ? 50 : 46,
              child: Obx(() {
                return ElevatedButton(
                  onPressed: controller.isUpdatingPassword.value
                      ? null
                      : () => controller.updatePassword(context, _formKey),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: AppColors.whiteColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: controller.isUpdatingPassword.value
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.whiteColor,
                    ),
                  )
                      : Text(
                    TextString.updatePasswordButton,
                    style: textTheme.labelLarge?.copyWith(
                      color: AppColors.whiteColor,
                      fontSize: isTablet ? 15 : 13.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

   // Password Field
  Widget _buildPasswordField(
      BuildContext context,
      TextTheme textTheme,
      bool isTablet, {
        required String label,
        required String hint,
        required TextEditingController textController,
        required bool obscureText,
        required VoidCallback onToggleVisibility,
        required FormFieldValidator<String> validator,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: isTablet ? 15 : 13.5,
            color: AppColors.blackColor,
          ),
        ),
        SizedBox(height: isTablet ? 8 : 6),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: AppColors.blackColor.withValues(alpha: 0.03),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextFormField(
            controller: textController,
            obscureText: obscureText,
            validator: validator,
            cursorColor: AppColors.primaryColor,
            style: textTheme.bodyMedium?.copyWith(
              fontSize: isTablet ? 15 : 13.5,
              color: AppColors.blackColor,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.backgroundOfScreenColor,
              hintText: hint,
              hintStyle: textTheme.titleSmall?.copyWith(
                fontSize: isTablet ? 14 : 12.5,
                color: AppColors.secondaryColor,
              ),
              prefixIcon: Icon(
                Icons.lock_outline_rounded,
                size: isTablet ? 22 : 19,
                color: AppColors.primaryColor,
              ),
              suffixIcon: Padding(
                padding: const EdgeInsets.only(right: 8),
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: onToggleVisibility,
                  child: Container(
                    width: isTablet ? 38 : 34,
                    height: isTablet ? 32 : 28,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      obscureText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: isTablet ? 18 : 16,
                      color: AppColors.whiteColor,
                    ),
                  ),
                ),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14,
                vertical: isTablet ? 14 : 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: AppColors.primaryColor,
                  width: 1.2,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.redColor),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.redColor),
              ),
            ),
          ),
        ),
      ],
    );
  }
}