import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/font_sizes.dart';
import 'package:flutter_application_1/core/constants/texts.dart';
import 'package:flutter_application_1/core/theme/colors.dart';
import 'package:flutter_application_1/core/utils/extensions/context_extension.dart';
import 'package:flutter_application_1/presentation/widgets/continue_button.dart';
import 'package:flutter_application_1/router/app_router.dart';
import 'package:go_router/go_router.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<OnboardingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("assets/onboard2.jpeg", fit: BoxFit.cover),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.screenWidth * 0.03,
                vertical: context.screenHeight * 0.05,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Spacer(flex: 2),
                  //Başlık
                  Text(
                    OnboardingTexts.title,
                    style: TextStyle(
                      fontSize: FontSizes.huge,
                      color: AppColors.surface,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: context.screenHeight * 0.07),
                  Center(
                    child: ContinueButton(
                      text: OnboardingTexts.continueText,
                      onTap: () => context.go(AppRoutes.permission.path),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
