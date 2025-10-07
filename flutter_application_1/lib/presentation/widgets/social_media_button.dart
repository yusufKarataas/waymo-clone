import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/font_sizes.dart';
import 'package:flutter_application_1/core/constants/padding_constants.dart';
import 'package:flutter_application_1/core/theme/colors.dart';
import 'package:flutter_application_1/core/utils/extensions/context_extension.dart';

class SocialMediaButton extends StatefulWidget {
  const SocialMediaButton({super.key, required this.onTap});
  final VoidCallback onTap;
  @override
  State<SocialMediaButton> createState() => _SocialMediaButtonState();
}

class _SocialMediaButtonState extends State<SocialMediaButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        width: context.screenWidth,
        height: context.screenHeight * 0.08,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: PaddingConstants.medium),
          child: Row(
            children: [
              Image.asset('assets/google.png'),
              SizedBox(width: context.screenWidth * 0.05),
              Text(
                "Add an account",
                style: TextStyle(
                  fontSize: FontSizes.medium,
                  fontWeight: FontWeight.w600,
                  color: AppColors.buttonColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
