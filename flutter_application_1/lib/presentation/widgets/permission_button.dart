import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/colors.dart';
import 'package:flutter_application_1/core/utils/extensions/context_extension.dart';

class PermissionButton extends StatefulWidget {
  const PermissionButton({super.key, required this.text, required this.onTap});
  final String text;
  final VoidCallback onTap;
  @override
  State<PermissionButton> createState() => _PermissionButtonState();
}

class _PermissionButtonState extends State<PermissionButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: context.screenWidth * 0.5,
        height: context.screenHeight * 0.055,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 233, 233, 233),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Center(
          child: Text(
            widget.text,
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 19,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
