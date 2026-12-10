import 'package:cleaning_app/Help/HelpController.dart';
import 'package:cleaning_app/Resources/Colors.dart';
import 'package:cleaning_app/Resources/IconString.dart';
import 'package:cleaning_app/Resources/ImageString.dart';
import 'package:cleaning_app/Resources/TextString.dart';
import 'package:cleaning_app/Sidebar/Sidebar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class _AccountFaqItem {
  final String question;
  final String answer;

  const _AccountFaqItem({
    required this.question,
    required this.answer,
  });
}

class HelpAccount extends StatefulWidget {
  const HelpAccount({super.key});

  @override
  State<HelpAccount> createState() => _HelpAccountState();
}

class _HelpAccountState extends State<HelpAccount> {
  final HelpController controller = Get.isRegistered<HelpController>()
      ? Get.find<HelpController>()
      : Get.put(HelpController());

  final List<_AccountFaqItem> _faqList = const [
    _AccountFaqItem(
      question: TextString.faqPersonalInfoQ,
      answer: TextString.faqPersonalInfoA,
    ),
    _AccountFaqItem(
      question: TextString.faqVerificationStatusQ,
      answer: TextString.faqVerificationStatusA,
    ),
    _AccountFaqItem(
      question: TextString.faqAccountUnderReviewQ,
      answer: TextString.faqAccountUnderReviewA,
    ),
    _AccountFaqItem(
      question: TextString.faqAccountSeeEarningsQ,
      answer: TextString.faqAccountSeeEarningsA,
    ),
    _AccountFaqItem(
      question: TextString.faqAccountDocRejectedQ,
      answer: TextString.faqAccountDocRejectedA,
    ),
    _AccountFaqItem(
      question: TextString.faqWorkWhileReviewQ,
      answer: TextString.faqWorkWhileReviewA,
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
                        TextString.helpAccountSectionTitle,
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
                  TextString.helpAccountHeaderTitle,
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
                  TextString.helpAccountHeaderSubtitle,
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

  // FaqOuter Card
  Widget _buildFaqOuterCard(TextTheme textTheme, bool isTablet) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 18 : 12),
      decoration: BoxDecoration(
        color: AppColors.containerBackground,
        borderRadius: BorderRadius.circular(isTablet ? 20 : 16),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackColor.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Obx(() {
        final int openIndex = controller.expandedAccountFaqIndex.value;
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
                onTap: () => controller.toggleAccountFaq(index),
              ),
            );
          }),
        );
      }),
    );
  }

  // Faq Tile
  Widget _buildFaqTile({
    required TextTheme textTheme,
    required _AccountFaqItem item,
    required bool isExpanded,
    required bool isTablet,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(isTablet ? 14 : 10),
        border: Border.all(
          color: AppColors.containerBackground,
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