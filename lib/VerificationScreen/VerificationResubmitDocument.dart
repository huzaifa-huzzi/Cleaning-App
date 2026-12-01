import 'package:cleaning_app/Resources/Colors.dart';
import 'package:cleaning_app/Resources/IconString.dart';
import 'package:cleaning_app/Resources/ImageString.dart';
import 'package:cleaning_app/Resources/Routes.dart';
import 'package:cleaning_app/Resources/TextString.dart';
import 'package:cleaning_app/Sidebar/Sidebar.dart';
import 'package:cleaning_app/VerificationScreen/VerificationController.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

class VerificationResubmitDocument extends StatefulWidget {
  const VerificationResubmitDocument({super.key});

  @override
  State<VerificationResubmitDocument> createState() =>
      _VerificationResubmitDocumentState();
}

class _VerificationResubmitDocumentState
    extends State<VerificationResubmitDocument> {
  final VerificationController controller = Get.find<VerificationController>();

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
                    TextString.uploadReplacementTitle,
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
                  child: _buildUploadCard(context, textTheme, isTablet),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
  /// ----------- Extra Widget --------------///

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
                      } else {
                        context.go(Routes.verifyScreen);
                      }
                    },
                  ),
                  const SizedBox(width: 4),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        TextString.resubmitDocumentTitle,
                        style: textTheme.headlineLarge?.copyWith(
                          color: AppColors.whiteColor,
                          fontSize: isTablet ? 24 : 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        TextString.resubmitDocumentSubtitle,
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

   // upload CArd
  Widget _buildUploadCard(
      BuildContext context,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return Obx(() {
      final String filePath = controller.resubmitFilePath.value;
      final String fileName = controller.resubmitFileName.value;
      final bool hasFile = filePath.isNotEmpty;

      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(isTablet ? 28 : 20),
        decoration: BoxDecoration(
          color: AppColors.containerBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.primaryColor.withValues(alpha: 0.35),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.blackColor.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => controller.pickResubmitDocument(
                source: ImageSource.gallery,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: isTablet ? 12 : 8),
                child: Column(
                  children: [
                    if (hasFile) ...[
                      Stack(
                        alignment: Alignment.topRight,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: kIsWeb
                                ? Image.network(
                              filePath,
                              height: isTablet ? 160 : 120,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  _buildSelectedFileBadge(
                                    fileName,
                                    textTheme,
                                    isTablet,
                                  ),
                            )
                                : Image.file(
                              File(filePath),
                              height: isTablet ? 160 : 120,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  _buildSelectedFileBadge(
                                    fileName,
                                    textTheme,
                                    isTablet,
                                  ),
                            ),
                          ),
                          IconButton(
                            onPressed: controller.clearResubmitDocument,
                            icon: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: AppColors.redColor,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.close,
                                size: 16,
                                color: AppColors.whiteColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        fileName.isNotEmpty ? fileName : filePath,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: isTablet ? 14 : 12,
                          color: AppColors.blackColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        TextString.changeFileButton,
                        style: textTheme.headlineSmall?.copyWith(
                          fontSize: isTablet ? 13 : 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ] else ...[
                      Container(
                        width: isTablet ? 48 : 30,
                        height: isTablet ? 48 : 30,
                        decoration: BoxDecoration(
                          color: AppColors.bookedBackground,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: SvgPicture.asset(
                          IconString.uploadReplacmentIcon,
                          width: isTablet ? 24 : 8,
                          height: isTablet ? 24 : 8,
                          colorFilter: const ColorFilter.mode(
                            AppColors.primaryColor,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      SizedBox(height: isTablet ? 14 : 12),
                      Text(
                        TextString.uploadYourFileHere,
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: isTablet ? 17 : 15,
                          color: AppColors.blackColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          text: TextString.fileFormatHintPrefix,
                          style: textTheme.titleSmall?.copyWith(
                            fontSize: isTablet ? 12 : 10,
                            color: AppColors.secondaryColor,
                          ),
                          children: [
                            TextSpan(
                              text: TextString.fileSizeLimitHint,
                              style: textTheme.titleSmall?.copyWith(
                                fontSize: isTablet ? 12 : 10,
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            SizedBox(height: isTablet ? 20 : 16),
            SizedBox(
              width: double.infinity,
              height: isTablet ? 48 : 44,
              child: ElevatedButton(
                onPressed: () => controller.submitForReview(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: AppColors.whiteColor,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: controller.isResubmitting.value
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.whiteColor,
                  ),
                )
                    : Text(
                  TextString.submitForReviewButton,
                  style: textTheme.labelLarge?.copyWith(
                    color: AppColors.whiteColor,
                    fontSize: isTablet ? 15 : 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

   // Select File badge
  Widget _buildSelectedFileBadge(
      String fileName,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 18 : 14),
      decoration: BoxDecoration(
        color: AppColors.bookedBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.insert_drive_file_outlined,
            color: AppColors.primaryColor,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              fileName,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
