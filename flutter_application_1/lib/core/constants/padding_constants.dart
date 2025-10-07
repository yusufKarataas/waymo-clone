import 'package:flutter/material.dart';

class PaddingConstants {
  static final double low = 8.0;
  static final double medium = 16.0;
  static final double high = 32.0;
}

class AppPaddings {
  static EdgeInsets screenPadding(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return EdgeInsets.only(
      left: size.width * 0.03,
      right: size.width * 0.03,
      top: size.height * 0.10,
      bottom: size.height * 0.078,
    );
  }

  static EdgeInsets screenPadding2(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return EdgeInsets.only(
      left: size.width * 0.03,
      right: size.width * 0.03,
      top: size.height * 0.05,
      bottom: size.height * 0.078,
    );
  }

  static const EdgeInsets horizontalsmall = EdgeInsets.symmetric(
    horizontal: 8.0,
  );
  static const EdgeInsets horizontalmedium = EdgeInsets.symmetric(
    horizontal: 16.0,
  );
  static const EdgeInsets horizontalhigh = EdgeInsets.symmetric(
    horizontal: 24.0,
  );
}
