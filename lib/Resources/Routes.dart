
import 'package:cleaning_app/Authentication/CreatePassword/CreatePassword.dart';
import 'package:cleaning_app/Authentication/ForgotPassword/ForgotPassword.dart';
import 'package:cleaning_app/Authentication/Login/LoginScreen.dart';
import 'package:cleaning_app/Authentication/Signup/SignupCleaning.dart';
import 'package:cleaning_app/Authentication/Signup/SignupDetailScreen.dart';
import 'package:cleaning_app/Authentication/Signup/SignupFace.dart';
import 'package:cleaning_app/Authentication/Signup/SignupIdentity.dart';
import 'package:cleaning_app/Authentication/Signup/SignupLastScreen.dart';
import 'package:cleaning_app/Authentication/Signup/SignupScreen.dart';
import 'package:cleaning_app/Authentication/Signup/SignupTerms.dart';
import 'package:cleaning_app/Authentication/Signup/SignupTutorial.dart';
import 'package:cleaning_app/Authentication/Signup/SignupVerifyScreen.dart';
import 'package:cleaning_app/Authentication/Signup/signupConfirmIdentity.dart';
import 'package:cleaning_app/Authentication/VerifyNumber/VerifyNumber.dart';
import 'package:cleaning_app/Booking/BookingPaymentConfirmation.dart';
import 'package:cleaning_app/Booking/BookingScreen.dart';
import 'package:cleaning_app/Booking/BookingShowingScreen.dart' show BookingShowingScreen;
import 'package:cleaning_app/Dashboard/DashboardMainScreen.dart';
import 'package:cleaning_app/Earning/EarningEnterPaymentScreen.dart';
import 'package:cleaning_app/Earning/EarningScreen.dart';
import 'package:cleaning_app/Earning/EarningSelectPayment.dart';
import 'package:cleaning_app/Earning/EarningUnpaidScreen.dart';
import 'package:cleaning_app/Earning/EarningViewAll.dart';
import 'package:cleaning_app/Help/HelpAccount.dart';
import 'package:cleaning_app/Help/HelpApp.dart';
import 'package:cleaning_app/Help/HelpContactSupport.dart';
import 'package:cleaning_app/Help/HelpJobScreen.dart';
import 'package:cleaning_app/Help/HelpPayment.dart';
import 'package:cleaning_app/Help/HelpScreen.dart';
import 'package:cleaning_app/Help/HelpSupportRequest.dart';
import 'package:cleaning_app/Help/HelpViewRequest.dart';
import 'package:cleaning_app/HomeScreen/BrowseJobScreen.dart';
import 'package:cleaning_app/HomeScreen/HomeChatScreen.dart';
import 'package:cleaning_app/HomeScreen/HomeJobDetailScreen.dart';
import 'package:cleaning_app/HomeScreen/HomeScreen.dart';
import 'package:cleaning_app/Onboarding/OnboardingScreen.dart';
import 'package:cleaning_app/Profile/ProfileMainScreen.dart';
import 'package:cleaning_app/Profile/ProfileUpdateScreen.dart';
import 'package:cleaning_app/Profile/ProfileVerifyNumber.dart';
import 'package:cleaning_app/Setting/Setting.dart';
import 'package:cleaning_app/Setting/SettingAppPermission.dart';
import 'package:cleaning_app/Setting/SettingChnagePassword.dart';
import 'package:cleaning_app/Setting/SettingDelete.dart';
import 'package:cleaning_app/Setting/SettingLanguages.dart';
import 'package:cleaning_app/Setting/SettingNotificationScreen.dart';
import 'package:cleaning_app/Setting/SettingPrivacy.dart';
import 'package:cleaning_app/Setting/SettingTermsAndCondition.dart';
import 'package:cleaning_app/Setting/settingPrivacyPolicy.dart';
import 'package:cleaning_app/Tutorial/TutorialScreen.dart';
import 'package:cleaning_app/Tutorial/TutorialWatch.dart';
import 'package:cleaning_app/VerificationScreen/VerificationResubmitDocument.dart';
import 'package:cleaning_app/VerificationScreen/VerificationScreen.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

class Routes {
  // Route names constants
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String forgotPassword = '/forgotPassword';
  static const String createPassword = '/createPassword';
  static const String verifyNumber = '/verify-number';
  static const String signup = '/signup';
  static const String signupVerify = '/signupVerify';
  static const String signupDetailScreen = '/signupDetailScreen';
  static const String signupFaceScreen = '/signupFaceScreen';
  static const String signupIdentity = '/signupIdentity';
  static const String signupConfirmIdentity = '/signupConfirmIdentity';
  static const String signupCleaning = '/signupCleaning';
  static const String signupTutorial = '/signupTutorial';
  static const String signupTerms = '/signupTerms';
  static const String signupLastScreen = '/signupLastScreen';
  static const String dashboardScreen = '/dashboardScreen';
  static const String homeScreen = '/homeScreen';
  static const String BrowseJobScreen = '/browseJobScreen';
  static const String homeJobDetailScreen = '/homeJobDetailScreen';
  static const String homeChatScreen = '/homeChatScreen';
  static const String bookingScreen = '/bookingScreen';
  static const String bookingShowingScreen = '/bookingShowingScreen';
  static const String bookingPaymentConfirmation = '/bookingPaymentConfirmation';
  static const String earningScreen = '/EarningScreen';
  static const String earningUnpaidCommission = '/earningUnpaidCommission';
  static const String earningSelectPayment = '/earningSelectPayment';
  static const String earningEnterPayment = '/earningEnterPayment';
  static const String earningViewAll = '/earningViewAll';
  static const String profileScreen = '/profileScreen';
  static const String profileUpdateScreen = '/profileUpdateScreen';
  static const String profileVerifyScreen = '/profileVerifyScreen';
  static const String verifyScreen = '/VerifyScreen';
  static const String verifyResubmitDocument = '/verifyResubmitDocument';
  static const String tutorialScreen = '/TutorialScreen';
  static const String tutorialWatch = '/TutorialWatch';
  static const String setting = '/Setting';
  static const String settingNotification = '/SettingNotification';
  static const String settingLanguages = '/settingLanguages';
  static const String settingChangePassword = '/settingChangePassword';
  static const String settingPrivacySecurity = '/settingPrivacySecurity';
  static const String settingPrivacyPolicy = '/settingPrivacyPolicy';
  static const String settingAppPermission = '/settingAppPermission';
  static const String settingTermsAndCondition = '/settingTermsAndCondition';
  static const String settingDelete = '/settingDelete';
  static const String help = '/helpScreen';
  static const String helpJob = '/helpJob';
  static const String helpPayment = '/helpPayment';
  static const String helpAccount = '/helpAccount';
  static const String helpApp = '/helpApp';
  static const String helpContact = '/helpContact';
  static const String helpSupportRequest = '/helpSupportRequest';
  static const String helpViewRequest = '/helpViewRequest';


  static final GoRouter router = GoRouter(
    initialLocation: onboarding,
    routes: [
      GoRoute(
        path: onboarding,
        name: 'onboarding',
        builder: (BuildContext context, GoRouterState state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: login,
        name: 'login',
        builder: (BuildContext context, GoRouterState state) => const LoginScreen(),
      ),
      GoRoute(
        path: forgotPassword,
        builder: (context, state) => const ForgotPassword(),
      ),
      GoRoute(
        path: verifyNumber,
        builder: (context, state) => const VerifyNumber(),
      ),
      GoRoute(
        path: createPassword,
        builder: (context, state) => const CreatePassword(),
      ),
      GoRoute(
        path: signup,
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: signupVerify,
        builder: (context, state) => const SignupVerifyScreen(),
      ),
      GoRoute(
        path: signupDetailScreen,
        builder: (context, state) => const SignupDetailScreen(),
      ),
      GoRoute(
        path: signupFaceScreen,
        builder: (context, state) => const SignupFace(),
      ),
      GoRoute(
        path: signupIdentity,
        builder: (context, state) => const SignupIdentity(),
      ),
      GoRoute(
        path: signupConfirmIdentity,
        builder: (context, state) => const SignupConfirmIdentity(),
      ),
      GoRoute(
        path: signupCleaning,
        builder: (context, state) => const SignupCleaning(),
      ),
      GoRoute(
        path: signupTutorial,
        builder: (context, state) => const SignupTutorial(),
      ),
      GoRoute(
        path: signupTerms,
        builder: (context, state) => const SignupTerms(),
      ),
      GoRoute(
        path: signupLastScreen,
        builder: (context, state) => const SignupLastScreen(),
      ),


      ShellRoute(
        builder: (context, state, child) {
          return DashboardMainScreen(child: child);
        },
        routes: [
           // Dashboard
          GoRoute(
            path: dashboardScreen,
            builder: (context, state) => const HomeScreen(),
          ),
          // Home Screen
          GoRoute(
            path: homeScreen,
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: BrowseJobScreen,
            builder: (context, state) => BrowseJobsScreen(),
          ),
          GoRoute(
            path: homeJobDetailScreen,
            builder: (context, state) => HomeJobDetailScreen(),
          ),
          GoRoute(
            path: homeChatScreen,
            builder: (context, state) => const HomeChatScreen(),
          ),
          // Booking
          GoRoute(
            path: bookingScreen,
            builder: (context, state) => const BookingScreen(),
          ),
          GoRoute(
            path: bookingShowingScreen,
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>?;
              final bool isCompleted = extra?['isCompleted'] ?? false;
              return BookingShowingScreen(isCompleted: isCompleted);
            },
          ),
          GoRoute(
            path: bookingPaymentConfirmation,
            builder: (context, state) =>  BookingPaymentConfirmation(),
          ),
          // Earning
          GoRoute(
            path: earningScreen,
            builder: (context, state) =>  EarningScreen(),
          ),
          GoRoute(
            path: earningUnpaidCommission,
            builder: (context, state) =>  EarningUnpaidScreen(),
          ),
          GoRoute(
            path: earningSelectPayment,
            builder: (context, state) =>  EarningSelectPayment(),
          ),
          GoRoute(
            path: earningEnterPayment,
            builder: (context, state) =>  EarningEnterPaymentScreen(),
          ),
          GoRoute(
            path: earningViewAll,
            builder: (context, state) =>  EarningViewAll(),
          ),
          // Profile
          GoRoute(
            path: profileScreen,
            builder: (context, state) =>  ProfileMainScreen(),
          ),
          GoRoute(
            path: profileUpdateScreen,
            builder: (context, state) =>  ProfileUpdateScreen(),
          ),
          GoRoute(
            path: profileVerifyScreen,
            builder: (context, state) =>  ProfileVerifyNumber(),
          ),
          // Verification
          GoRoute(
            path: verifyScreen,
            builder: (context, state) =>  VerificationScreen(),
          ),
          GoRoute(
            path: verifyResubmitDocument,
            builder: (context, state) =>  VerificationResubmitDocument(),
          ),
          // Tutorial Screen
          GoRoute(
            path: tutorialScreen,
            builder: (context, state) =>  TutorialScreen(),
          ),
          GoRoute(
            path: tutorialWatch,
            builder: (context, state) =>  TutorialWatch(),
          ),
          // Setting
          GoRoute(
            path: setting,
            builder: (context, state) =>  SettingScreen(),
          ),
          GoRoute(
            path: settingNotification,
            builder: (context, state) =>  SettingNotificationScreen(),
          ),
          GoRoute(
            path: settingLanguages,
            builder: (context, state) =>  SettingLanguages(),
          ),
          GoRoute(
            path: settingChangePassword,
            builder: (context, state) =>  SettingChangePassword(),
          ),
          GoRoute(
            path: settingPrivacySecurity,
            builder: (context, state) =>  SettingPrivacy(),
          ),
          GoRoute(
            path: Routes.settingPrivacyPolicy,
            builder: (context, state) =>  SettingPrivacyPolicy(),
          ),
          GoRoute(
            path: Routes.settingAppPermission,
            builder: (context, state) =>  SettingAppPermission(),
          ),
          GoRoute(
            path: Routes.settingTermsAndCondition,
            builder: (context, state) =>  SettingTermsAndCondition(),
          ),
          GoRoute(
            path: Routes.settingDelete,
            builder: (context, state) =>  SettingDelete(),
          ),
          // help
          GoRoute(
            path: Routes.help,
            builder: (context, state) =>  HelpScreen(),
          ),
          GoRoute(
            path: Routes.helpJob,
            builder: (context, state) =>  HelpJobScreen(),
          ),
          GoRoute(
            path: Routes.helpPayment,
            builder: (context, state) =>  HelpPayment(),
          ),
          GoRoute(
            path: Routes.helpAccount,
            builder: (context, state) =>  HelpAccount(),
          ),
          GoRoute(
            path: Routes.helpApp,
            builder: (context, state) =>  HelpApp(),
          ),
          GoRoute(
            path: Routes.helpContact,
            builder: (context, state) =>  HelpContactSupport(),
          ),
          GoRoute(
            path: Routes.helpSupportRequest,
            builder: (context, state) =>  HelpSupportRequest(),
          ),
          GoRoute(
            path: Routes.helpViewRequest,
            builder: (context, state) =>  HelpViewRequest(),
          ),
        ],
      ),
    ],
  );
}
