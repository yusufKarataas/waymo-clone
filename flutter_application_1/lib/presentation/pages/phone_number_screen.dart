import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/font_sizes.dart';
import 'package:flutter_application_1/core/constants/padding_constants.dart';
import 'package:flutter_application_1/core/constants/texts.dart';
import 'package:flutter_application_1/core/utils/extensions/context_extension.dart';
import 'package:flutter_application_1/presentation/widgets/continue_button.dart';
import 'package:flutter_application_1/presentation/widgets/custom_textfield.dart';
import 'package:flutter_application_1/router/app_router.dart';
import 'package:go_router/go_router.dart';

class PhoneNumberScreen extends StatefulWidget {
  const PhoneNumberScreen({super.key});

  @override
  State<PhoneNumberScreen> createState() => _PhoneNumberScreenState();
}

class _PhoneNumberScreenState extends State<PhoneNumberScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: AppPaddings.screenPadding(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              PhoneNumberTexts.title,
              style: TextStyle(
                fontSize: FontSizes.huge,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: context.screenHeight * 0.02),
            Text(
              PhoneNumberTexts.subtitle,
              style: TextStyle(
                fontSize: FontSizes.medium + 2,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: context.screenHeight * 0.03),
            CustomTextfield(),
            Spacer(flex: 2),
            Center(
              child: ContinueButton(
                text: OnboardingTexts.continueText,
                onTap: () => context.go(AppRoutes.codeVerification.path),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
