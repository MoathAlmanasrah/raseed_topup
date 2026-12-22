import 'package:flutter/material.dart';

class Responsive {
  Responsive._();

  static const double compact = 720;
  static const double medium = 1100;
  static const double maxContentWidth = 1180;

  static Size sizeOf(BuildContext context) => MediaQuery.sizeOf(context);

  static bool isCompact(BuildContext context) =>
      sizeOf(context).width < compact;

  static bool isMedium(BuildContext context) {
    final width = sizeOf(context).width;
    return width >= compact && width < medium;
  }

  static bool isExpanded(BuildContext context) =>
      sizeOf(context).width >= medium;

  static double pagePadding(BuildContext context) {
    if (isCompact(context)) return 20;
    if (isMedium(context)) return 28;
    return 36;
  }

  static int beneficiaryColumns(BuildContext context) {
    if (isCompact(context)) return 1;
    if (isMedium(context)) return 2;
    return 2;
  }
}
