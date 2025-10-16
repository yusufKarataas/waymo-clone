import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/font_sizes.dart';
import 'package:flutter_application_1/core/theme/colors.dart';
import 'package:flutter_application_1/core/utils/extensions/context_extension.dart';

class CustomCard extends StatefulWidget {
  const CustomCard({super.key});

  @override
  State<CustomCard> createState() => _CustomCardState();
}

class _CustomCardState extends State<CustomCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.screenWidth,
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: context.screenHeight * 0.02,
          horizontal: context.screenWidth * 0.05,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Try us out in other places",
              style: TextStyle(
                color: AppColors.primary,
                fontSize: FontSizes.medium,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              "Stay tuned for updates as we expand",
              style: TextStyle(color: AppColors.textColor),
            ),
          ],
        ),
      ),
    );
  }
}
