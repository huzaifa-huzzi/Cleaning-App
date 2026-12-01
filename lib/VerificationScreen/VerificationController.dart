import 'package:cleaning_app/Resources/IconString.dart';
import 'package:cleaning_app/Resources/Routes.dart';
import 'package:cleaning_app/Resources/TextString.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';


enum VerificationStatus { approved, rejected, pending }

class DocumentVerificationItem {
  final String id;
  final String title;
  final String subtitle;
  final String svgIcon;
  final VerificationStatus status;

  const DocumentVerificationItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.svgIcon,
    required this.status,
  });

  DocumentVerificationItem copyWith({
    String? id,
    String? title,
    String? subtitle,
    String? svgIcon,
    VerificationStatus? status,
  }) {
    return DocumentVerificationItem(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      svgIcon: svgIcon ?? this.svgIcon,
      status: status ?? this.status,
    );
  }
}

class VerificationController extends GetxController {
  final RxBool isResubmitting = false.obs;
  final RxBool hasUnreadNotifications = true.obs;

  final RxString resubmitFilePath = ''.obs;
  final RxString resubmitFileName = ''.obs;

  final RxList<DocumentVerificationItem> documents =
      <DocumentVerificationItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadVerificationDocuments();
  }

  void loadVerificationDocuments() {
    documents.assignAll([
      const DocumentVerificationItem(
        id: 'profile_photo',
        title: TextString.profilePhotoTitle,
        subtitle: TextString.profilePhotoSubtitle,
        svgIcon: IconString.profileIcon,
        status: VerificationStatus.approved,
      ),
      DocumentVerificationItem(
        id: 'identity_document',
        title: TextString.identityDocumentTitle,
        subtitle: TextString.identityDocumentSubtitle,
        svgIcon: IconString.identityIcon,
        status: VerificationStatus.approved,
      ),
      DocumentVerificationItem(
        id: 'work_rights',
        title: TextString.workRightsTitle,
        subtitle: TextString.workRightsSubtitle,
        svgIcon: IconString.workShield,
        status: VerificationStatus.approved,
      ),
      DocumentVerificationItem(
        id: 'visa_evidence',
        title: TextString.visaEvidenceTitle,
        subtitle: TextString.visaEvidenceRejectedSubtitle,
        svgIcon: IconString.visaEvidence,
        status: VerificationStatus.rejected,
      ),
    ]);
  }

  bool get hasRejectedDocument =>
      documents.any((doc) => doc.status == VerificationStatus.rejected);

  bool get isAllApproved =>
      documents.isNotEmpty &&
          documents.every((doc) => doc.status == VerificationStatus.approved);

  Future<void> pickResubmitDocument({
    ImageSource source = ImageSource.gallery,
  }) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? pickedFile = await picker.pickImage(
        source: source,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        resubmitFilePath.value = pickedFile.path;
        resubmitFileName.value = pickedFile.name;
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to pick file: $e');
    }
  }

  void clearResubmitDocument() {
    resubmitFilePath.value = '';
    resubmitFileName.value = '';
  }

  void resubmitVisaEvidence(BuildContext context) {
    clearResubmitDocument();
    context.push(Routes.verifyResubmitDocument);
  }

  Future<void> submitForReview(BuildContext context) async {
    if (isResubmitting.value) return;

    if (resubmitFilePath.value.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(TextString.selectFileFirstMessage),
          ),
        );
      }
      return;
    }

    isResubmitting.value = true;
    try {
      await Future.delayed(const Duration(milliseconds: 600));

      final int visaIndex =
      documents.indexWhere((doc) => doc.id == 'visa_evidence');
      if (visaIndex != -1) {
        documents[visaIndex] = documents[visaIndex].copyWith(
          subtitle: TextString.visaEvidencePendingSubtitle,
          status: VerificationStatus.pending,
        );
        documents.refresh();
      }

      clearResubmitDocument();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(TextString.visaResubmittedMessage),
          ),
        );
        if (Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      }
    } finally {
      isResubmitting.value = false;
    }
  }

  void onNotificationTap() {
    hasUnreadNotifications.value = false;
  }
}