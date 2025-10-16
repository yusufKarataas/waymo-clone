import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/font_sizes.dart';
import 'package:flutter_application_1/core/constants/padding_constants.dart';
import 'package:flutter_application_1/core/theme/colors.dart';
import 'package:flutter_application_1/core/utils/extensions/context_extension.dart';
import 'package:flutter_application_1/presentation/widgets/custom_card.dart';
import 'package:flutter_application_1/presentation/widgets/text_with_button.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: AppPaddings.screenPadding2(context),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.more_horiz, color: AppColors.primary),
                ),
              ],
            ),
            Text(
              "We're not in this area yet",
              style: TextStyle(
                fontSize: FontSizes.huge,
                color: AppColors.primary,
              ),
            ),
            SizedBox(height: context.screenHeight * 0.02),
            Image.asset("assets/car.png", width: context.screenWidth * 0.6),
            SizedBox(height: context.screenHeight * 0.02),
            CustomCard(),
            SizedBox(height: context.screenHeight * 0.02),
            TextWithButton(),
            SizedBox(height: context.screenHeight * 0.1),
            Text(
              "More about Waymo",
              style: TextStyle(
                color: AppColors.primary,
                fontSize: FontSizes.extraLarge,
                fontWeight: FontWeight.w500,
              ),
            ),
            TextWithButton(
              subtitle:
                  "Enter it now to ride in one of our active serive areas",
            ),
          ],
        ),
      ),
    );
  }
}
