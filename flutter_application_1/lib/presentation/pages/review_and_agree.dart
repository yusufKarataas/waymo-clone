import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/font_sizes.dart';
import 'package:flutter_application_1/core/constants/padding_constants.dart';
import 'package:flutter_application_1/core/constants/texts.dart';
import 'package:flutter_application_1/core/theme/colors.dart';
import 'package:flutter_application_1/core/utils/extensions/context_extension.dart';
import 'package:flutter_application_1/presentation/widgets/continue_button.dart';
import 'package:flutter_application_1/router/app_router.dart';
import 'package:go_router/go_router.dart';

class ReviewAndAgree extends StatefulWidget {
  const ReviewAndAgree({super.key});

  @override
  State<ReviewAndAgree> createState() => _ReviewAndAgreeState();
}

class _ReviewAndAgreeState extends State<ReviewAndAgree> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: AppPaddings.screenPadding(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ReviewAndAgreeTexts.reviewTitle,
              style: TextStyle(fontSize: FontSizes.huge),
              textAlign: TextAlign.start,
            ),
            SizedBox(height: context.screenHeight * 0.02),

            // RichText ile kısmi renk
            RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: FontSizes.medium + 2,
                  color: AppColors.textColor,
                ),
                children: [
                  const TextSpan(
                    text: "By choosing the button below, you agree to Waymo's ",
                  ),
                  TextSpan(
                    text: "Terms of Service",
                    style: TextStyle(color: Colors.blue),
                  ),
                  const TextSpan(text: ", acknowledge you've read the "),
                  TextSpan(
                    text: "Privacy Policy",
                    style: TextStyle(color: Colors.blue),
                  ),
                  const TextSpan(text: ", and confirm you're at least "),
                  TextSpan(
                    text: "18 years old",
                    style: TextStyle(color: Colors.red),
                  ),
                  const TextSpan(text: "."),
                ],
              ),
            ),

            SizedBox(height: context.screenHeight * 0.02),
            Text(
              ReviewAndAgreeTexts.reviewSubtitle2,
              style: TextStyle(
                fontSize: FontSizes.medium + 2,
                color: AppColors.textColor,
              ),
            ),
            Spacer(),
            ContinueButton(
              text: ReviewAndAgreeTexts.agreeButton,
              onTap: () => context.go(AppRoutes.phoneNumber.path),
            ),
          ],
        ),
      ),
    );
  }
}
