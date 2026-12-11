import 'package:cleaning_app/Help/HelpController.dart';
import 'package:cleaning_app/Resources/Colors.dart';
import 'package:cleaning_app/Resources/IconString.dart';
import 'package:cleaning_app/Resources/ImageString.dart';
import 'package:cleaning_app/Resources/TextString.dart';
import 'package:cleaning_app/Sidebar/Sidebar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';


class HelpViewRequest extends StatefulWidget {
  const HelpViewRequest({super.key});

  @override
  State<HelpViewRequest> createState() => _HelpViewRequestState();
}

class _HelpViewRequestState extends State<HelpViewRequest> {
  final HelpController controller = Get.isRegistered<HelpController>()
      ? Get.find<HelpController>()
      : Get.put(HelpController());

  static const HelpRequestDetailModel _fallbackDesignModel =
  HelpRequestDetailModel(
    id: 'Request #SR-1024',
    title: 'Unable to receive job notifications',
    category: 'App & Technical Issues',
    submittedAt: '09 Nov 2026 · 10:30 AM',
    status: SupportRequestStatus.pending,
    explanation:
    'I am not receiving notifications when new cleaning jobs become available, even though I am online.',
    attachmentName: 'Notification-error.png',
    supportResponse:
    'Please check whether notifications are enabled in your device settings. Let us know if the issue continues.',
    responseDate: '09 Nov 2026 · 12:15 PM',
  );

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
                vertical: isTablet ? 22 : 18,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: isTablet ? 860 : double.infinity,
                  ),
                  child: Obx(() {
                    final HelpRequestDetailModel detail =
                        controller.selectedRequestDetail.value ??
                            _fallbackDesignModel;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          TextString.requestDetailsSectionTitle,
                          style: textTheme.headlineMedium?.copyWith(
                            color: AppColors.blackColor,
                            fontSize: isTablet ? 18 : 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 14),
                        _buildRequestDetailCard(detail, textTheme, isTablet),
                        if (detail.supportResponse != null &&
                            detail.supportResponse!.trim().isNotEmpty) ...[
                          SizedBox(height: isTablet ? 24 : 20),
                          Text(
                            TextString.supportResponseSectionTitle,
                            style: textTheme.headlineMedium?.copyWith(
                              color: AppColors.blackColor,
                              fontSize: isTablet ? 18 : 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 14),
                          _buildSupportResponseCard(detail, textTheme, isTablet),
                        ],
                      ],
                    );
                  }),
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
                  TextString.helpViewRequestHeaderTitle,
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
                  TextString.helpViewRequestHeaderSubtitle,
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

   // Request Detail Card
  Widget _buildRequestDetailCard(
      HelpRequestDetailModel detail,
      TextTheme textTheme,
      bool isTablet,
      ) {
    final bool isPending = detail.isPending;
    final Color badgeColor = isPending
        ? AppColors.yellowColor
        : AppColors.mainGreenColor;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 22 : 16),
      decoration: BoxDecoration(
        color: AppColors.containerBackground,
        borderRadius: BorderRadius.circular(isTablet ? 18 : 14),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackColor.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      detail.id,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.primaryColor,
                        fontSize: isTablet ? 16 : 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${TextString.requestSubmittedOnPrefix}${detail.submittedAt}',
                      style: textTheme.titleSmall?.copyWith(
                        color: AppColors.secondaryColor,
                        fontSize: isTablet ? 13 : 11.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 12 : 10,
                  vertical: isTablet ? 5 : 4,
                ),
                decoration: BoxDecoration(
                  color: badgeColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  detail.statusLabel,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontSize: isTablet ? 12 : 10.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isTablet ? 18 : 14),
          _buildDetailBlock(
            label: TextString.requestSubjectLabel,
            value: detail.title,
            textTheme: textTheme,
            isTablet: isTablet,
          ),
          SizedBox(height: isTablet ? 16 : 12),
          _buildDetailBlock(
            label: TextString.requestIssueCategoryLabel,
            value: detail.category,
            textTheme: textTheme,
            isTablet: isTablet,
          ),
          SizedBox(height: isTablet ? 16 : 12),
          _buildDetailBlock(
            label: TextString.requestExplanationLabel,
            value: detail.explanation,
            textTheme: textTheme,
            isTablet: isTablet,
          ),
          if (detail.attachmentName != null &&
              detail.attachmentName!.trim().isNotEmpty) ...[
            SizedBox(height: isTablet ? 16 : 12),
            Text(
              TextString.requestAttachmentLabel,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.blackColor,
                fontSize: isTablet ? 15 : 13.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            _buildAttachmentTile(detail.attachmentName!, textTheme, isTablet),
          ],
        ],
      ),
    );
  }

   // Detail Block
  Widget _buildDetailBlock({
    required String label,
    required String value,
    required TextTheme textTheme,
    required bool isTablet,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.bodyMedium?.copyWith(
            color: AppColors.blackColor,
            fontSize: isTablet ? 15 : 13.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: textTheme.titleSmall?.copyWith(
            color: AppColors.secondaryColor,
            fontSize: isTablet ? 14 : 12.5,
            height: 1.4,
          ),
        ),
      ],
    );
  }

   // AttachmentFile
  Widget _buildAttachmentTile(
      String fileName,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? 14 : 12,
        vertical: isTablet ? 12 : 10,
      ),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(isTablet ? 12 : 10),
        border: Border.all(color: AppColors.containerBackground),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            IconString.galleryIcon,
            width: isTablet ? 22 : 18,
            height: isTablet ? 22 : 18,
            colorFilter: const ColorFilter.mode(
              AppColors.primaryColor,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              fileName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.secondaryColor,
                fontSize: isTablet ? 14 : 12.5,
              ),
            ),
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: () => controller.onDownloadAttachment(fileName),
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: isTablet ? 34 : 25,
              height: isTablet ? 34 : 25,
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: SvgPicture.asset(
                IconString.downloadIcon,
                width: isTablet ? 22 : 14,
                height: isTablet ? 22 : 14,
                colorFilter: const ColorFilter.mode(
                  AppColors.whiteColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

   // Support Response Card
  Widget _buildSupportResponseCard(
      HelpRequestDetailModel detail,
      TextTheme textTheme,
      bool isTablet,
      ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 20 : 15),
      decoration: BoxDecoration(
        color: AppColors.containerBackground,
        borderRadius: BorderRadius.circular(isTablet ? 18 : 14),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackColor.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            TextString.supportTeamSenderTitle,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.blackColor,
              fontSize: isTablet ? 15 : 13.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            detail.supportResponse ?? '',
            style: textTheme.titleSmall?.copyWith(
              color: AppColors.secondaryColor,
              fontSize: isTablet ? 14 : 12.5,
              height: 1.4,
            ),
          ),
          if (detail.responseDate != null &&
              detail.responseDate!.trim().isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              detail.responseDate!,
              style: textTheme.titleSmall?.copyWith(
                color: AppColors.blackColor,
                fontSize: isTablet ? 13 : 11.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }
}