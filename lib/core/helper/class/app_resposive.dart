import 'package:flutter/material.dart';

class AppResposive {
  AppResposive._();

  static final AppResposive instance = AppResposive._();
  double height(final context) {
    return MediaQuery.of(context).size.height;
  }

  double width(final context) {
    return MediaQuery.of(context).size.width;
  }

  bool isTablet(final BuildContext context) => width(context) >= 600;
}
