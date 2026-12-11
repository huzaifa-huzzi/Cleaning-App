import 'package:cleaning_app/Help/HelpController.dart';
import 'package:cleaning_app/Resources/Colors.dart';
import 'package:cleaning_app/Resources/IconString.dart';
import 'package:cleaning_app/Resources/ImageString.dart';
import 'package:cleaning_app/Resources/TextString.dart';
import 'package:cleaning_app/Sidebar/Sidebar.dart';
import 'package:flutter/material.dart';
import 'dart:typed_data';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class HelpContactSupport extends StatefulWidget {
  const HelpContactSupport({super.key});

  @override
  State<HelpContactSupport> createState() => _HelpContactSupportState();
}

class _HelpContactSupportState extends State<HelpContactSupport> {
  final HelpController controller = Get.isRegistered<HelpController>()
      ? Get.find<HelpController>()
      : Get.put(HelpController());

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
                vertical: isTablet ? 24 : 18,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: isTablet ? 720 : double.infinity,
                  ),
                  child: _buildFormCard(context, textTheme, isTablet),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// -------- Extra Widget ------------///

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
        top: isTablet ? 56 : 46,
        left: isTablet ? 28 : 14,
        right: isTablet ? 32 : 20,
      ),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        image: DecorationImage(
          image: AssetImage(ImageString.homebackgroundScreen),
          fit: BoxFit.cover,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.arrow_back_rounded,
              color: AppColors.whiteColor,
              size: isTablet ? 26 : 22,
            ),
          ),
          SizedBox(width: isTablet ? 8 : 4),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  TextString.helpContactHeaderTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.headlineLarge?.copyWith(
                    color: AppColors.whiteColor,
                    fontSize: isTablet ? 24 : 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  TextString.helpContactHeaderSubtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall?.copyWith(
                    color: AppColors.whiteColor.withValues(alpha: 0.8),
                    fontSize: isTablet ? 14 : 12,
                  ),
                ),
              ],
            ),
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
    );
  }

  // Form Card
  Widget _buildFormCard(
      BuildContext context,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? 28 : 18,
        vertical: isTablet ? 28 : 22,
      ),
      decoration: BoxDecoration(
        color: AppColors.photoBackground,
        borderRadius: BorderRadius.circular(isTablet ? 22 : 18),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackColor.withValues(alpha: 0.04),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset(ImageString.helpContact,width: 70,height: 70,),
          const SizedBox(height: 12),
          Text(
            TextString.contactTellUsIssueTitle,
            textAlign: TextAlign.center,
            style: textTheme.headlineMedium?.copyWith(
              color: AppColors.blackColor,
              fontSize: isTablet ? 22 : 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            TextString.contactTellUsIssueSubtitle,
            textAlign: TextAlign.center,
            style: textTheme.titleSmall?.copyWith(
              color: AppColors.secondaryColor,
              fontSize: isTablet ? 14 : 12.5,
              height: 1.4,
            ),
          ),
          SizedBox(height: isTablet ? 24 : 20),
          _buildFieldLabel(
              textTheme, TextString.contactIssueCategoryLabel, isTablet),
          const SizedBox(height: 8),
          _buildCategoryDropdown(context, textTheme, isTablet),
          SizedBox(height: isTablet ? 18 : 14),
          _buildFieldLabel(textTheme, TextString.contactSubjectLabel, isTablet),
          const SizedBox(height: 8),
          _buildTextField(
            textTheme: textTheme,
            textController: controller.subjectController,
            hintText: TextString.contactSubjectHint,
            isTablet: isTablet,
          ),
          SizedBox(height: isTablet ? 18 : 14),
          _buildFieldLabel(
              textTheme, TextString.contactDescriptionLabel, isTablet),
          const SizedBox(height: 8),
          _buildTextField(
            textTheme: textTheme,
            textController: controller.descriptionController,
            hintText: TextString.contactDescriptionHint,
            isTablet: isTablet,
            maxLines: isTablet ? 5 : 4,
          ),
          SizedBox(height: isTablet ? 18 : 14),
          _buildFieldLabel(
              textTheme, TextString.contactAttachmentLabel, isTablet),
          const SizedBox(height: 8),
          _buildScreenshotSection(textTheme, isTablet),
          SizedBox(height: isTablet ? 24 : 20),
          _buildSubmitButton(textTheme, isTablet),
        ],
      ),
    );
  }

  Widget _buildFieldLabel(TextTheme textTheme, String label, bool isTablet) {
    return Text(
      label,
      style: textTheme.bodyMedium?.copyWith(
        color: AppColors.blackColor,
        fontSize: isTablet ? 15 : 13.5,
        fontWeight: FontWeight.w600,
      ),
    );
  }

   // Category Dropdown
  Widget _buildCategoryDropdown(
      BuildContext context,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return LayoutBuilder(
      builder: (layoutContext, constraints) {
        return Obx(() {
          final String currentValue = controller.selectedIssueCategory.value;

          return DropdownButtonHideUnderline(
            child: DropdownButton2<String>(
              isExpanded: true,
              value: currentValue.isEmpty ? null : currentValue,
              hint: Text(
                TextString.contactIssueCategoryHint,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.secondaryColor,
                  fontSize: isTablet ? 15 : 13.5,
                ),
              ),
              items: controller.issueCategories.map((String category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(
                    category,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.blackColor,
                      fontSize: isTablet ? 15 : 13.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
              onChanged: controller.setIssueCategory,
              buttonStyleData: ButtonStyleData(
                height: isTablet ? 56 : 50,
                width: constraints.maxWidth,
                padding: EdgeInsets.symmetric(horizontal: isTablet ? 16 : 14),
                decoration: BoxDecoration(
                  color: AppColors.fieldColors,
                  borderRadius: BorderRadius.circular(isTablet ? 12 : 10),
                  border: Border.all(color: AppColors.containerBackground),
                ),
              ),
              iconStyleData: IconStyleData(
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColors.blackColor,
                  size: isTablet ? 24 : 20,
                ),
              ),
              dropdownStyleData: DropdownStyleData(
                maxHeight: isTablet ? 340 : 280,
                width: constraints.maxWidth,
                decoration: BoxDecoration(
                  color: AppColors.fieldColors,
                  borderRadius: BorderRadius.circular(isTablet ? 12 : 10),
                  border: Border.all(color: AppColors.containerBackground),
                ),
                offset: const Offset(0, -4),
              ),
              menuItemStyleData: MenuItemStyleData(
                height: isTablet ? 48 : 44,
                padding: EdgeInsets.symmetric(horizontal: isTablet ? 16 : 14),
              ),
            ),
          );
        });
      },
    );
  }

   // TextField
  Widget _buildTextField({
    required TextTheme textTheme,
    required TextEditingController textController,
    required String hintText,
    required bool isTablet,
    int maxLines = 1,
  }) {
    return TextField(
      cursorColor: AppColors.blackColor,
      controller: textController,
      maxLines: maxLines,
      style: textTheme.bodyMedium?.copyWith(
        color: AppColors.blackColor,
        fontSize: isTablet ? 15 : 13.5,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: AppColors.secondaryColor,
          fontSize: isTablet ? 15 : 13.5,
        ),
        filled: true,
        fillColor: AppColors.fieldColors,
        contentPadding: EdgeInsets.symmetric(
          horizontal: isTablet ? 16 : 14,
          vertical: isTablet ? 16 : 13,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(isTablet ? 12 : 10),
          borderSide: const BorderSide(color: AppColors.containerBackground),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(isTablet ? 12 : 10),
          borderSide: const BorderSide(color: AppColors.primaryColor),
        ),
      ),
    );
  }

   //Screenshot Section
  Widget _buildScreenshotSection(TextTheme textTheme, bool isTablet) {
    return Obx(() {
      final XFile? file = controller.pickedScreenshot.value;

      if (file == null) {
        return InkWell(
          onTap: () => controller.pickSupportScreenshot(
            source: ImageSource.gallery,
          ),
          borderRadius: BorderRadius.circular(isTablet ? 12 : 10),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: isTablet ? 20 : 16),
            decoration: BoxDecoration(
              color: AppColors.fieldColors,
              borderRadius: BorderRadius.circular(isTablet ? 12 : 10),
              border: Border.all(
                color: AppColors.primaryColor.withValues(alpha: 0.45),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.attach_file_rounded,
                  color: AppColors.primaryColor,
                  size: isTablet ? 26 : 22,
                ),
                const SizedBox(height: 6),
                Text(
                  TextString.contactUploadScreenshotText,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.blackColor,
                    fontSize: isTablet ? 14 : 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      }

      return Container(
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(isTablet ? 12 : 10),
          border: Border.all(color: AppColors.containerBackground),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(isTablet ? 12 : 10),
                  ),
                  child: FutureBuilder<Uint8List>(
                    future: file.readAsBytes(),
                    builder: (context, snapshot) {
                      if (snapshot.hasData && snapshot.data != null) {
                        return Image.memory(
                          snapshot.data!,
                          width: double.infinity,
                          height: isTablet ? 220 : 170,
                          fit: BoxFit.cover,
                        );
                      }
                      return Container(
                        width: double.infinity,
                        height: isTablet ? 220 : 170,
                        alignment: Alignment.center,
                        child: const CircularProgressIndicator(strokeWidth: 2),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: InkWell(
                    onTap: controller.clearSupportScreenshot,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: AppColors.blackColor.withValues(alpha: 0.72),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        color: AppColors.whiteColor,
                        size: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? 14 : 12,
                vertical: isTablet ? 10 : 8,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      file.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleSmall?.copyWith(
                        color: AppColors.secondaryColor,
                        fontSize: isTablet ? 13 : 11.5,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: () => controller.pickSupportScreenshot(
                      source: ImageSource.gallery,
                    ),
                    child: Text(
                      'Change',
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.primaryColor,
                        fontSize: isTablet ? 13.5 : 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

   // Button
  Widget _buildSubmitButton(TextTheme textTheme, bool isTablet) {
    return Obx(() {
      final bool loading = controller.isSubmittingSupport.value;
      return SizedBox(
        width: double.infinity,
        height: isTablet ? 54 : 48,
        child: ElevatedButton(
          onPressed: loading ? null : controller.submitSupportRequest,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
            foregroundColor: AppColors.whiteColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(isTablet ? 14 : 12),
            ),
          ),
          child: loading
              ? const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2.2,
              color: AppColors.whiteColor,
            ),
          )
              : Text(
            TextString.contactSubmitButtonText,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.whiteColor,
              fontSize: isTablet ? 16 : 14.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    });
  }
}