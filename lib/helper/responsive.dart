import 'package:flutter/material.dart';

/// 📱 RESPONSIVE
class Responsive {
  Responsive._();
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 768;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width < 1024 &&
          MediaQuery.of(context).size.width >= 768;
}