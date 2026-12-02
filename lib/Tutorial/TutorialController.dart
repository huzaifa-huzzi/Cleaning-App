
import 'package:cleaning_app/Resources/ImageString.dart';
import 'package:cleaning_app/Resources/Routes.dart';
import 'package:cleaning_app/Resources/TextString.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';

class TutorialController extends GetxController {
  late VideoPlayerController videoController;

  final RxBool isVideoInitialized = false.obs;
  final RxBool isPlaying = false.obs;
  final RxBool isTutorialCompleted = true.obs;
  final RxBool hasUnreadNotifications = true.obs;
  final RxBool isOpeningTutorial = false.obs;
  final RxBool isCompletingTutorial = false.obs;

  final RxList<String> reviewTopics = <String>[
    TextString.topicUnderstandingJobRequests,
    TextString.topicPlatformCommission,
    TextString.topicCleaningStandardsSafety,
    TextString.topicCancellationsPunctuality,
    TextString.topicComplaintsReporting,
  ].obs;

  @override
  void onInit() {
    super.onInit();
    _initVideoPlayer();
  }

  void _initVideoPlayer() {
    videoController =
    VideoPlayerController.asset(ImageString.cleaningServiceVideo)
      ..initialize().then((_) {
        isVideoInitialized.value = true;
        isPlaying.value = videoController.value.isPlaying;
      }).catchError((_) {
        isVideoInitialized.value = false;
      });

    videoController.addListener(_videoListener);
  }

  void _videoListener() {
    if (!videoController.value.isInitialized) return;
    isPlaying.value = videoController.value.isPlaying;
  }

  void togglePlayPause() {
    if (!isVideoInitialized.value) return;
    if (videoController.value.isPlaying) {
      videoController.pause();
    } else {
      videoController.play();
    }
  }

  void onNotificationTap() {
    hasUnreadNotifications.value = false;
  }

  /// TutorialScreen se TutorialWatch screen open karne ke liye
  void openTutorialAgain(BuildContext context) {
    if (isOpeningTutorial.value) return;
    isOpeningTutorial.value = true;
    try {
      context.push(Routes.tutorialWatch);
    } finally {
      isOpeningTutorial.value = false;
    }
  }

  /// TutorialWatch screen par "Complete tutorial" button ke liye
  Future<void> completeTutorial(BuildContext context) async {
    if (isCompletingTutorial.value) return;
    isCompletingTutorial.value = true;
    try {
      if (isVideoInitialized.value && videoController.value.isPlaying) {
        videoController.pause();
      }
      await Future.delayed(const Duration(milliseconds: 300));
      isTutorialCompleted.value = true;

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(
            content: Text(TextString.tutorialCompletedSuccess),
          ),
        );
        if (context.canPop()) {
          context.pop();
        } else if (Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      }
    } finally {
      isCompletingTutorial.value = false;
    }
  }

  @override
  void onClose() {
    videoController.removeListener(_videoListener);
    videoController.dispose();
    super.onClose();
  }
}