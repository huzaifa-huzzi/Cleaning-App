import 'package:cleaning_app/Help/HelpController.dart';
import 'package:cleaning_app/Resources/Colors.dart';
import 'package:cleaning_app/Resources/IconString.dart';
import 'package:cleaning_app/Resources/ImageString.dart';
import 'package:cleaning_app/Resources/TextString.dart';
import 'package:cleaning_app/Sidebar/Sidebar.dart';
import 'package:flutter/material.dart';


import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class _FaqItem {
  final String question;
  final String answer;

  const _FaqItem({
    required this.question,
    required this.answer,
  });
}

class HelpJobScreen extends StatefulWidget {
  const HelpJobScreen({super.key});

  @override
  State<HelpJobScreen> createState() => _HelpJobScreenState();
}

class _HelpJobScreenState extends State<HelpJobScreen> {
  final HelpController controller = Get.isRegistered<HelpController>()
      ? Get.find<HelpController>()
      : Get.put(HelpController());

  final List<_FaqItem> _faqList = const [
    _FaqItem(
      question: TextString.faqFindJobsQ,
      answer: TextString.faqFindJobsA,
    ),
    _FaqItem(
      question: TextString.faqAcceptJobQ,
      answer: TextString.faqAcceptJobA,
    ),
    _FaqItem(
      question: TextString.faqMultipleJobsQ,
      answer: TextString.faqMultipleJobsA,
    ),
    _FaqItem(
      question: TextString.faqCancelBookingQ,
      answer: TextString.faqCancelBookingA,
    ),
    _FaqItem(
      question: TextString.faqCustomerAddressQ,
      answer: TextString.faqCustomerAddressA,
    ),
    _FaqItem(
      question: TextString.faqContactCustomerQ,
      answer: TextString.faqContactCustomerA,
    ),
  ];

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
                    maxWidth: isTablet ? 860 : double.infinity,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        TextString.helpJobSectionTitle,
                        style: textTheme.headlineMedium?.copyWith(
                          color: AppColors.blackColor,
                          fontSize: isTablet ? 18 : 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _buildFaqOuterCard(textTheme, isTablet),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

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
                  TextString.helpJobHeaderTitle,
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
                  TextString.helpJobHeaderSubtitle,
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

  Widget _buildFaqOuterCard(TextTheme textTheme, bool isTablet) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 18 : 12),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(isTablet ? 20 : 16),
        border: Border.all(color: AppColors.containerBackground),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackColor.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Obx(() {
        final int openIndex = controller.expandedFaqIndex.value;
        return Column(
          children: List.generate(_faqList.length, (index) {
            final item = _faqList[index];
            final bool isExpanded = openIndex == index;
            final bool isLast = index == _faqList.length - 1;

            return Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : (isTablet ? 12 : 10)),
              child: _buildFaqTile(
                textTheme: textTheme,
                item: item,
                isExpanded: isExpanded,
                isTablet: isTablet,
                onTap: () => controller.toggleFaq(index),
              ),
            );
          }),
        );
      }),
    );
  }

  Widget _buildFaqTile({
    required TextTheme textTheme,
    required _FaqItem item,
    required bool isExpanded,
    required bool isTablet,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isExpanded
            ? AppColors.containerBackground.withValues(alpha: 0.65)
            : AppColors.whiteColor,
        borderRadius: BorderRadius.circular(isTablet ? 14 : 10),
        border: Border.all(
          color: isExpanded
              ? AppColors.primaryColor.withValues(alpha: 0.35)
              : AppColors.containerBackground,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(isTablet ? 14 : 10),
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? 20 : 14,
                vertical: isTablet ? 16 : 13,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      item.question,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.blackColor,
                        fontSize: isTablet ? 16 : 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  AnimatedRotation(
                    turns: isExpanded ? 0.5 : 0.0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: AppColors.blackColor,
                      size: isTablet ? 24 : 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: EdgeInsets.fromLTRB(
                isTablet ? 20 : 14,
                0,
                isTablet ? 20 : 14,
                isTablet ? 16 : 13,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(
                    height: 1,
                    thickness: 0.8,
                    color: AppColors.backgroundOfScreenColor,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item.answer,
                    style: textTheme.titleSmall?.copyWith(
                      color: AppColors.secondaryColor,
                      fontSize: isTablet ? 14 : 12.5,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
            crossFadeState: isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }
}