import 'package:cleaning_app/Help/HelpController.dart';
import 'package:cleaning_app/Resources/Colors.dart';
import 'package:cleaning_app/Resources/IconString.dart';
import 'package:cleaning_app/Resources/ImageString.dart';
import 'package:cleaning_app/Resources/TextString.dart';
import 'package:cleaning_app/Sidebar/Sidebar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';



class HelpSupportRequest extends StatefulWidget {
  const HelpSupportRequest({super.key});

  @override
  State<HelpSupportRequest> createState() => _HelpSupportRequestState();
}

class _HelpSupportRequestState extends State<HelpSupportRequest> {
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
                vertical: isTablet ? 22 : 18,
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
                        TextString.helpSupportSectionTitle,
                        style: textTheme.headlineMedium?.copyWith(
                          color: AppColors.blackColor,
                          fontSize: isTablet ? 18 : 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _buildFilterTabsRow(context, isTablet),
                      const SizedBox(height: 16),
                      _buildRequestsList(textTheme, isTablet),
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
                  TextString.helpSupportHeaderTitle,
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
                  TextString.helpSupportHeaderSubtitle,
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

  Widget _buildFilterTabsRow(BuildContext context, bool isTablet) {
    return Obx(() {
      final int allCount = controller.allRequestsCount;
      final int pendingCount = controller.pendingRequestsCount;
      final int resolvedCount = controller.resolvedRequestsCount;

      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _buildTabButton(
              context,
              title: '${TextString.supportFilterAll} $allCount',
              index: 0,
              isTablet: isTablet,
            ),
            SizedBox(width: isTablet ? 12 : 8),
            _buildTabButton(
              context,
              title: '${TextString.supportFilterPending} $pendingCount',
              index: 1,
              isTablet: isTablet,
            ),
            SizedBox(width: isTablet ? 12 : 8),
            _buildTabButton(
              context,
              title: '${TextString.supportFilterResolved} $resolvedCount',
              index: 2,
              isTablet: isTablet,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildTabButton(
      BuildContext context, {
        required String title,
        required int index,
        required bool isTablet,
      }) {
    bool isSelected = controller.selectedTab.value == index;

    return GestureDetector(
      onTap: () => controller.changeTab(index),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isTablet ? 20 : 14,
          vertical: isTablet ? 12 : 10,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryColor
              : AppColors.unselectedFilterColor,
          borderRadius: BorderRadius.circular(30),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.whiteColor,
            fontSize: isTablet ? 14 : 12,
            fontWeight: FontWeight.w600,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget _buildRequestsList(TextTheme textTheme, bool isTablet) {
    return Obx(() {
      final List<SupportRequestItem> items = controller.filteredSupportRequests;

      if (items.isEmpty) {
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(isTablet ? 28 : 22),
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
          child: Text(
            TextString.supportEmptyRequestsMessage,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.secondaryColor,
              fontSize: isTablet ? 15 : 13.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      }

      return Column(
        children: List.generate(items.length, (index) {
          final item = items[index];
          final bool isLast = index == items.length - 1;

          return Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : (isTablet ? 14 : 12)),
            child: _buildRequestCard(item, textTheme, isTablet),
          );
        }),
      );
    });
  }

  Widget _buildRequestCard(
      SupportRequestItem item,
      TextTheme textTheme,
      bool isTablet,
      ) {
    final bool isPending = item.isPending;
    final Color badgeColor = isPending
        ? AppColors.yellowColor
        : AppColors.mainGreenColor;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 18 : 14),
      decoration: BoxDecoration(
        color: AppColors.containerBackground,
        borderRadius: BorderRadius.circular(isTablet ? 18 : 14),
        border: Border.all(
          color: AppColors.whiteColor.withValues(alpha: 0.6),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackColor.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.blackColor,
                    fontSize: isTablet ? 16 : 14.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  item.id,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall?.copyWith(
                    color: AppColors.secondaryColor,
                    fontSize: isTablet ? 13.5 : 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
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
                  item.statusLabel,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontSize: isTablet ? 12 : 10.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                item.date,
                style: textTheme.titleSmall?.copyWith(
                  color: AppColors.secondaryColor,
                  fontSize: isTablet ? 13 : 11.5,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: isTablet ? 36 : 32,
                child: ElevatedButton(
                  onPressed: () => controller.onViewSupportRequest(item,context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: AppColors.whiteColor,
                    elevation: 0,
                    padding: EdgeInsets.symmetric(
                      horizontal: isTablet ? 16 : 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    TextString.supportViewRequestButton,
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.whiteColor,
                      fontSize: isTablet ? 12.5 : 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
