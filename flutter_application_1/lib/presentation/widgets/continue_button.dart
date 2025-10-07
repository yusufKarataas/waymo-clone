import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/font_sizes.dart';
import 'package:flutter_application_1/core/theme/colors.dart';
import 'package:flutter_application_1/core/utils/extensions/context_extension.dart';

class ContinueButton extends StatefulWidget {
  const ContinueButton({super.key, required this.text, required this.onTap});
  final String text;
  final VoidCallback onTap;
  @override
  State<ContinueButton> createState() => _ContiuneButtonState();
}

class _ContiuneButtonState extends State<ContinueButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: context.screenWidth,
        height: context.screenHeight * 0.07,
        decoration: BoxDecoration(
          color: AppColors.buttonColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            widget.text,
            style: TextStyle(
              color: AppColors.surface,
              fontSize: FontSizes.large,
            ),
          ),
        ),
      ),
    );
  }
}
