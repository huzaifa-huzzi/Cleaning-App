

import 'package:cleaning_app/Help/HelpViewRequest.dart';
import 'package:cleaning_app/Resources/Routes.dart';
import 'package:cleaning_app/Resources/TextString.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

enum SupportRequestStatus { pending, resolved }

class SupportRequestItem {
  final String id;
  final String title;
  final String category;
  final String date;
  final SupportRequestStatus status;
  final String description;

  const SupportRequestItem({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.status,
    required this.description,
  });

  bool get isPending => status == SupportRequestStatus.pending;

  String get statusLabel => isPending ? 'In Progress' : 'Resolved';
}

class HelpRequestDetailModel {
  final String id;
  final String title;
  final String category;
  final String submittedAt;
  final SupportRequestStatus status;
  final String explanation;
  final String? attachmentName;
  final String? supportResponse;
  final String? responseDate;

  const HelpRequestDetailModel({
    required this.id,
    required this.title,
    required this.category,
    required this.submittedAt,
    required this.status,
    required this.explanation,
    this.attachmentName,
    this.supportResponse,
    this.responseDate,
  });

  bool get isPending => status == SupportRequestStatus.pending;

  String get statusLabel => isPending
      ? TextString.supportStatusInProgress
      : TextString.supportStatusResolved;
}



class HelpController extends GetxController {
  final RxBool hasUnreadNotifications = true.obs;
  final RxInt currentNavIndex = 3.obs;

  final RxInt expandedFaqIndex = (-1).obs;
  final RxInt expandedPaymentFaqIndex = (-1).obs;

  void toggleFaq(int index) {
    if (expandedFaqIndex.value == index) {
      expandedFaqIndex.value = -1;
    } else {
      expandedFaqIndex.value = index;
    }
  }
  void togglePaymentFaq(int index) {
    if (expandedPaymentFaqIndex.value == index) {
      expandedPaymentFaqIndex.value = -1;
    } else {
      expandedPaymentFaqIndex.value = index;
    }
  }
  final RxInt expandedAccountFaqIndex = (-1).obs;

  void toggleAccountFaq(int index) {
    if (expandedAccountFaqIndex.value == index) {
      expandedAccountFaqIndex.value = -1;
    } else {
      expandedAccountFaqIndex.value = index;
    }
  }
  final RxInt expandedAppFaqIndex = (-1).obs;

  void toggleAppFaq(int index) {
    if (expandedAppFaqIndex.value == index) {
      expandedAppFaqIndex.value = -1;
    } else {
      expandedAppFaqIndex.value = index;
    }
  }

  void onNotificationTap() {
    hasUnreadNotifications.value = false;
  }

  void onJobsAndBookingsTap(BuildContext context) {
    context.push(Routes.helpJob);
  }

  void onPaymentAndCommissionTap(BuildContext context) {
    context.push(Routes.helpPayment);
  }

  void onAccountAndVerificationTap(BuildContext context) {
    context.push(Routes.helpAccount);
  }

  void onAppAndTechnicalTap(BuildContext context) {
    context.push(Routes.helpApp);
  }

  void onContactSupportTap(BuildContext context) {
    context.push(Routes.helpContact);
  }

  void onMySupportRequestsTap(BuildContext context) {
    context.push(Routes.helpSupportRequest);
  }

  // Contact Support state
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  // Contact Support form & image_picker state
  final ImagePicker _imagePicker = ImagePicker();
  final RxString selectedIssueCategory = ''.obs;
  final Rxn<XFile> pickedScreenshot = Rxn<XFile>();
  final RxBool isSubmittingSupport = false.obs;

  final List<String> issueCategories = const [
    'Jobs & Bookings',
    'Payments & Earnings',
    'Account & Verification',
    'Customer Issues',
    'App & Technical Issues',
    'Safety & Emergencies',
    'Other',
  ];

  void setIssueCategory(String? value) {
    if (value != null) {
      selectedIssueCategory.value = value;
    }
  }

  Future<void> pickSupportScreenshot({
    ImageSource source = ImageSource.gallery,
  }) async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: source,
        imageQuality: 85,
      );

      if (image != null) {
        pickedScreenshot.value = image;
      }
    } catch (e) {
      Get.snackbar(
        'Upload Failed',
        'Could not select screenshot. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void clearSupportScreenshot() {
    pickedScreenshot.value = null;
  }

  Future<void> submitSupportRequest() async {
    final String subject = subjectController.text;
    final String description = descriptionController.text;

    if (selectedIssueCategory.value.isEmpty) {
      Get.snackbar(
        'Missing Category',
        'Please select an issue category.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (subject.trim().isEmpty) {
      Get.snackbar(
        'Missing Subject',
        'Please enter an issue subject.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (description.trim().isEmpty) {
      Get.snackbar(
        'Missing Description',
        'Please explain your issue.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isSubmittingSupport.value = true;
    await Future.delayed(const Duration(milliseconds: 600));
    isSubmittingSupport.value = false;

    Get.snackbar(
      'Request Submitted',
      'Your support request has been sent.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onBottomNavTap(int index) {
    currentNavIndex.value = index;
  }

  final RxInt selectedTab = 0.obs;

  final RxList<SupportRequestItem> supportRequests = <SupportRequestItem>[
    const SupportRequestItem(
      id: '#SUP1024',
      title: 'Payment not received',
      category: 'Payments & Earnings',
      date: '08 Nov 2026',
      status: SupportRequestStatus.pending,
      description: 'Payout for completed job has not arrived yet.',
    ),
    const SupportRequestItem(
      id: '#SUP1019',
      title: 'Document verification issue',
      category: 'Account & Verification',
      date: '05 Nov 2026',
      status: SupportRequestStatus.pending,
      description: 'Uploaded ID card is still showing under review.',
    ),
    const SupportRequestItem(
      id: '#SUP1024',
      title: 'Payment not received',
      category: 'Payments & Earnings',
      date: '08 Nov 2026',
      status: SupportRequestStatus.resolved,
      description: 'Commission adjustment was settled.',
    ),
    const SupportRequestItem(
      id: '#SUP1024',
      title: 'Payment not received',
      category: 'Payments & Earnings',
      date: '08 Nov 2026',
      status: SupportRequestStatus.resolved,
      description: 'Bank transfer receipt confirmed by support.',
    ),
    const SupportRequestItem(
      id: '#SUP1024',
      title: 'Payment not received',
      category: 'Payments & Earnings',
      date: '08 Nov 2026',
      status: SupportRequestStatus.resolved,
      description: 'Previous payout discrepancy resolved.',
    ),
    const SupportRequestItem(
      id: '#SUP1024',
      title: 'Payment not received',
      category: 'Payments & Earnings',
      date: '08 Nov 2026',
      status: SupportRequestStatus.resolved,
      description: 'Earnings balance updated in account.',
    ),
  ].obs;

  int get allRequestsCount => supportRequests.length;

  int get pendingRequestsCount => supportRequests
      .where((item) => item.status == SupportRequestStatus.pending)
      .length;

  int get resolvedRequestsCount => supportRequests
      .where((item) => item.status == SupportRequestStatus.resolved)
      .length;

  List<SupportRequestItem> get filteredSupportRequests {
    if (selectedTab.value == 1) {
      return supportRequests
          .where((item) => item.status == SupportRequestStatus.pending)
          .toList();
    }
    if (selectedTab.value == 2) {
      return supportRequests
          .where((item) => item.status == SupportRequestStatus.resolved)
          .toList();
    }
    return supportRequests;
  }

  void changeTab(int index) {
    selectedTab.value = index;
  }

  void onViewSupportRequest(SupportRequestItem item,BuildContext context) {
    context.push(Routes.helpViewRequest);
    Get.snackbar(
      item.id,
      '${item.title} (${item.statusLabel})',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  final Rxn<SupportRequestItem> selectedRequest = Rxn<SupportRequestItem>();

  void openSupportRequestDetail(SupportRequestItem item) {
    selectedRequest.value = item;
    Get.to(() => const HelpViewRequest());
  }

  void onDownloadAttachment(String fileName) {
    Get.snackbar(
      'Attachment',
      'Downloading $fileName...',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  final Rxn<HelpRequestDetailModel> selectedRequestDetail =
  Rxn<HelpRequestDetailModel>();

  void openRequestDetail(SupportRequestItem item) {
    selectedRequestDetail.value = HelpRequestDetailModel(
      id: item.id,
      title: item.title,
      category: item.category,
      submittedAt: item.date,
      status: item.status,
      explanation: item.description,
      attachmentName: 'Notification-error.png',
      supportResponse:
      'Please check whether notifications are enabled in your device settings. Let us know if the issue continues.',
      responseDate: '09 Nov 2026 · 12:15 PM',
    );
    Get.to(() => const HelpViewRequest());
  }
}