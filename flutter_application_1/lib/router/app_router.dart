import 'package:flutter_application_1/presentation/pages/choose_account.dart';
import 'package:flutter_application_1/presentation/pages/code_screen.dart';
import 'package:flutter_application_1/presentation/pages/home_page.dart';
import 'package:flutter_application_1/presentation/pages/onboarding_page.dart';
import 'package:flutter_application_1/presentation/pages/permission_screen.dart';
import 'package:flutter_application_1/presentation/pages/phone_number_screen.dart';
import 'package:flutter_application_1/presentation/pages/review_and_agree.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';

enum AppRoutes {
  onboarding,
  permission,
  chooseAccount,
  reviewAndAgree,
  phoneNumber,
  home,
  codeVerification,
}

final appRouter = GoRouter(
  initialLocation: '/onboarding',
  routes: [
    GoRoute(
      path: AppRoutes.onboarding.path,
      name: AppRoutes.onboarding.name,
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: OnboardingPage(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return PageTransition(
            type: PageTransitionType.rightToLeft,
            duration: Duration(milliseconds: 150),
            child: child,
            inheritTheme: true,
            ctx: context,
          ).buildTransitions(context, animation, secondaryAnimation, child);
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.chooseAccount.path,
      name: AppRoutes.chooseAccount.name,
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: ChooseAccount(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return PageTransition(
            type: PageTransitionType.rightToLeft,
            duration: Duration(milliseconds: 150),
            child: child,
            inheritTheme: true,
            ctx: context,
          ).buildTransitions(context, animation, secondaryAnimation, child);
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.permission.path,
      name: AppRoutes.permission.name,
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: PermissionScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return PageTransition(
            type: PageTransitionType.rightToLeft,
            duration: Duration(milliseconds: 150),
            child: child,
            inheritTheme: true,
            ctx: context,
          ).buildTransitions(context, animation, secondaryAnimation, child);
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.phoneNumber.path,
      name: AppRoutes.phoneNumber.name,
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: PhoneNumberScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return PageTransition(
            type: PageTransitionType.rightToLeft,
            duration: Duration(milliseconds: 150),
            child: child,
            inheritTheme: true,
            ctx: context,
          ).buildTransitions(context, animation, secondaryAnimation, child);
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.reviewAndAgree.path,
      name: AppRoutes.reviewAndAgree.name,
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: ReviewAndAgree(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return PageTransition(
            type: PageTransitionType.rightToLeft,
            duration: Duration(milliseconds: 150),
            child: child,
            inheritTheme: true,
            ctx: context,
          ).buildTransitions(context, animation, secondaryAnimation, child);
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.home.path,
      name: AppRoutes.home.name,
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: HomePage(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return PageTransition(
            type: PageTransitionType.rightToLeft,
            duration: Duration(milliseconds: 150),
            child: child,
            inheritTheme: true,
            ctx: context,
          ).buildTransitions(context, animation, secondaryAnimation, child);
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.codeVerification.path,
      name: AppRoutes.codeVerification.name,
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: CodeScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return PageTransition(
            type: PageTransitionType.rightToLeft,
            duration: Duration(milliseconds: 150),
            child: child,
            inheritTheme: true,
            ctx: context,
          ).buildTransitions(context, animation, secondaryAnimation, child);
        },
      ),
    ),
  ],
);

extension AppRouterExtension on AppRoutes {
  String get path {
    switch (this) {
      case AppRoutes.onboarding:
        return '/onboarding';
      case AppRoutes.permission:
        return '/permission';
      case AppRoutes.chooseAccount:
        return '/choose_account';
      case AppRoutes.reviewAndAgree:
        return '/review_and_agree';
      case AppRoutes.phoneNumber:
        return '/phone_number';
      case AppRoutes.home:
        return '/home';
      case AppRoutes.codeVerification:
        return '/code_verification';
    }
  }

  String get name => toString().split('.').last;
}
