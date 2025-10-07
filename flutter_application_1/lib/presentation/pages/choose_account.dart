import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/font_sizes.dart';
import 'package:flutter_application_1/core/constants/padding_constants.dart';
import 'package:flutter_application_1/core/theme/colors.dart';
import 'package:flutter_application_1/core/utils/extensions/context_extension.dart';
import 'package:flutter_application_1/presentation/widgets/permission_dialog.dart';
import 'package:flutter_application_1/presentation/widgets/social_media_button.dart';
import 'package:flutter_application_1/router/app_router.dart';
import 'package:go_router/go_router.dart';

class ChooseAccount extends StatefulWidget {
  const ChooseAccount({super.key});

  @override
  State<ChooseAccount> createState() => _ChooseAccountState();
}

class _ChooseAccountState extends State<ChooseAccount> {
  bool _showDialog = false;

  void _onshowdialog() {
    setState(() {
      _showDialog = true;
    });
  }

  void _onAllow() {
    setState(() {
      _showDialog = false;
    });
    context.go(AppRoutes.reviewAndAgree.path);
  }

  void _onDeny() {
    setState(() {
      _showDialog = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: AppPaddings.screenPadding(context),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Choose Account",
                    style: TextStyle(
                      fontSize: FontSizes.huge,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: context.screenHeight * 0.02),
                  Text(
                    "Select an account to use with Waymo. We'll use your name, email, and profile picture.",
                    style: TextStyle(
                      fontSize: FontSizes.medium,
                      color: AppColors.textColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: context.screenHeight * 0.03),
                  SocialMediaButton(onTap: _onshowdialog),
                ],
              ),
            ),
            if (_showDialog)
              Container(
                color: Colors.black.withOpacity(0.3),
                width: double.infinity,
                height: double.infinity,
                child: Center(
                  child: PermissionDialog(
                    title: '"Waymo" Wants to Use "google.com" to Sign In',
                    subtitle:
                        'This allows the app and website to share information about you',
                    onAllow: _onAllow,
                    onDeny: _onDeny,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
