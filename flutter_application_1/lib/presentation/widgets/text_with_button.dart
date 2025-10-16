import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/font_sizes.dart';
import 'package:flutter_application_1/core/theme/colors.dart';
import 'package:flutter_application_1/core/utils/extensions/context_extension.dart';
import 'package:flutter_application_1/presentation/widgets/transparent_button.dart';

class TextWithButton extends StatelessWidget {
  const TextWithButton({super.key, this.subtitle});
  final String? subtitle;
  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        width: context.screenWidth,
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: context.screenHeight * 0.0125,
            horizontal: context.screenWidth * 0.05,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "App access for returning customers",
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: FontSizes.medium,
                  fontWeight: FontWeight.w500,
                ),
              ),
              subtitle != null
                  ? Text(
                      subtitle ?? "",
                      style: TextStyle(color: AppColors.textColor),
                    )
                  : SizedBox(height: 0),
              SizedBox(height: context.screenHeight * 0.02),
              TransparentButton(text: "Get into the app"),
            ],
          ),
        ),
      ),
    );
  }
}
