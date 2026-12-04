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

class SettingLanguages extends StatefulWidget {
  const SettingLanguages({super.key});

  @override
  State<SettingLanguages> createState() => _SettingLanguagesState();
}

class _SettingLanguagesState extends State<SettingLanguages> {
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
                        TextString.youSelectedTitle,
                        textTheme,
                        isTablet,
                      ),
                      const SizedBox(height: 10),
                      _buildYouSelectedCard(textTheme, isTablet),
                      SizedBox(height: isTablet ? 24 : 20),
                      _buildSectionHeading(
                        TextString.allLanguagesTitle,
                        textTheme,
                        isTablet,
                      ),
                      const SizedBox(height: 10),
                      _buildAllLanguagesCard(context, textTheme, isTablet),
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

  /// ------------- Extra Widget --------------///
  //header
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
                        TextString.languageScreenTitle,
                        style: textTheme.headlineLarge?.copyWith(
                          color: AppColors.whiteColor,
                          fontSize: isTablet ? 24 : 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        TextString.languageScreenSubtitle,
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

  // Flag Avatar
  Widget _buildFlagAvatar(String countryCode, bool isTablet) {
    return Container(
      width: isTablet ? 34 : 28,
      height: isTablet ? 34 : 28,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.backgroundOfScreenColor,
        shape: BoxShape.circle,
      ),
      child: Text(
        controller.getFlagEmoji(countryCode),
        style: TextStyle(fontSize: isTablet ? 20 : 17),
      ),
    );
  }

   // youSelectedCard
  Widget _buildYouSelectedCard(TextTheme textTheme, bool isTablet) {
    return Obx(() {
      final String name = controller.selectedLanguageName.value;
      final String code = controller.selectedLanguageCountryCode.value;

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
        child: Row(
          children: [
            _buildFlagAvatar(code, isTablet),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                name,
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: isTablet ? 16 : 14,
                  color: AppColors.blackColor,
                ),
              ),
            ),
            Icon(
              Icons.check_circle_outline_rounded,
              size: isTablet ? 22 : 19,
              color: AppColors.mainGreenColor,
            ),
          ],
        ),
      );
    });
  }

   // All languages Card
  Widget _buildAllLanguagesCard(
      BuildContext context,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? 22 : 16,
        vertical: isTablet ? 18 : 14,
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
      child: Column(
        children: [
          Obx(() {
            final bool hasQuery = controller.languageSearchQuery.value.isNotEmpty;
            return TextField(
              controller: controller.languageSearchController,
              onChanged: controller.onLanguageSearchChanged,
              cursorColor: AppColors.primaryColor,
              style: textTheme.bodyMedium?.copyWith(
                fontSize: isTablet ? 15 : 13,
                color: AppColors.blackColor,
              ),
              decoration: InputDecoration(
                isDense: true,
                filled: true,
                fillColor: AppColors.whiteColor,
                hintText: TextString.languageSearchHint,
                hintStyle: textTheme.titleSmall?.copyWith(
                  fontSize: isTablet ? 14 : 12.5,
                  color: AppColors.secondaryColor,
                ),
                prefixIcon: Icon(
                  Icons.search_rounded,
                  size: isTablet ? 22 : 19,
                  color: AppColors.blackColor,
                ),
                suffixIcon: hasQuery
                    ? IconButton(
                  icon: Icon(
                    Icons.close_rounded,
                    size: isTablet ? 20 : 18,
                    color: AppColors.secondaryColor,
                  ),
                  onPressed: controller.clearLanguageSearch,
                )
                    : null,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: isTablet ? 13 : 10,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: AppColors.unselectedFilterColor,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            );
          }),
          SizedBox(height: isTablet ? 14 : 10),
          Obx(() {
            final List<LanguageItem> items = controller.filteredLanguages;
            final String activeName = controller.selectedLanguageName.value;

            if (items.isEmpty) {
              return SizedBox(
                height: isTablet ? 240 : 195,
                child: Center(
                  child: Text(
                    TextString.noLanguageFoundText,
                    style: textTheme.titleSmall?.copyWith(
                      fontSize: isTablet ? 14 : 12.5,
                      color: AppColors.secondaryColor,
                    ),
                  ),
                ),
              );
            }

            return SizedBox(
              height: isTablet ? 245 : 198,
              child: ListView.separated(
                padding: EdgeInsets.zero,
                itemCount: items.length,
                separatorBuilder: (_, __) =>
                    SizedBox(height: isTablet ? 12 : 8),
                itemBuilder: (context, index) {
                  final LanguageItem item = items[index];
                  final bool isSelected = item.name == activeName;

                  return InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => controller.selectLanguage(item),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          _buildFlagAvatar(item.countryCode, isTablet),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item.name,
                              style: textTheme.bodyMedium?.copyWith(
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                fontSize: isTablet ? 16 : 14,
                                color: AppColors.blackColor,
                              ),
                            ),
                          ),
                          Icon(
                            isSelected
                                ? Icons.check_circle_outline_rounded
                                : Icons.radio_button_unchecked_rounded,
                            size: isTablet ? 22 : 19,
                            color: isSelected
                                ? AppColors.mainGreenColor
                                : AppColors.unselectedFilterColor,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}
