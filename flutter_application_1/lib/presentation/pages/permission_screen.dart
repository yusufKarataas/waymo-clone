import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/font_sizes.dart';
import 'package:flutter_application_1/core/constants/texts.dart';
import 'package:flutter_application_1/core/theme/colors.dart';
import 'package:flutter_application_1/core/utils/extensions/context_extension.dart';
import 'package:flutter_application_1/presentation/widgets/continue_button.dart';
import 'package:flutter_application_1/presentation/widgets/permission_dialog.dart';
import 'package:flutter_application_1/router/app_router.dart';
import 'package:go_router/go_router.dart';

class PermissionScreen extends StatefulWidget {
  const PermissionScreen({super.key});

  @override
  State<PermissionScreen> createState() => _PermissionScreenState();
}

class _PermissionScreenState extends State<PermissionScreen> {
  bool _showDialog = false;

  void _onContiunePressed() {
    setState(() {
      _showDialog = true;
    });
  }

  void _onAllow() {
    setState(() {
      _showDialog = false;
    });
    context.go(AppRoutes.chooseAccount.path);
  }

  void _onDeny() {
    setState(() {
      _showDialog = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background2,
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.only(
                left: context.screenWidth * 0.03,
                right: context.screenWidth * 0.03,
                bottom: context.screenHeight * 0.05,
                top: context.screenHeight * 0.1,
              ),
              child: _texts(onContinue: _onContiunePressed),
            ),

            if (_showDialog)
              Container(
                color: Colors.black.withOpacity(0.3),
                child: PermissionDialog(
                  title: PermissionDialogTexts.title,
                  subtitle: PermissionDialogTexts.subtitle,
                  onAllow: _onAllow,
                  onDeny: _onDeny,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _texts extends StatelessWidget {
  const _texts({required this.onContinue});
  final VoidCallback onContinue;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppTexts.permissionTitle,
          style: TextStyle(
            fontSize: FontSizes.huge,
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: context.screenHeight * 0.02),
        Text(
          PermissionDialogTexts.subtitle2,
          style: TextStyle(
            fontSize: FontSizes.large,
            color: AppColors.textColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: context.screenHeight * 0.04),
        Text(
          PermissionDialogTexts.title2,
          style: TextStyle(
            fontSize: FontSizes.large,
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          PermissionDialogTexts.subtitle3,
          style: TextStyle(
            fontSize: FontSizes.large - 0.5,
            color: AppColors.textColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: context.screenHeight * 0.03),
        Text(
          PermissionDialogTexts.title3,
          style: TextStyle(
            fontSize: FontSizes.large,
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          PermissionDialogTexts.subtitle4,
          style: TextStyle(
            fontSize: FontSizes.large,
            color: AppColors.textColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        Spacer(flex: 2),
        SizedBox(height: context.screenHeight * 0.07),
        Center(
          child: ContinueButton(text: AppTexts.continueText, onTap: onContinue),
        ),
      ],
    );
  }
}
