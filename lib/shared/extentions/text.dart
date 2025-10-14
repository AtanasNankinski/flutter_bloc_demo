import 'package:flutter/material.dart';

import 'package:flutter_bloc_demo/shared/style/colors.dart';

extension TextExtention on BuildContext {
  // Default Theme Text Styles
  TextStyle? bodySmall() => Theme.of(this).textTheme.bodySmall;
  TextStyle? bodyMedium() => Theme.of(this).textTheme.bodyMedium;
  TextStyle? bodyLarge() => Theme.of(this).textTheme.bodyLarge;
  TextStyle? headlineSmall() => Theme.of(this).textTheme.headlineSmall;
  TextStyle? headlineMedium() => Theme.of(this).textTheme.headlineMedium;
  TextStyle? headlineLarge() => Theme.of(this).textTheme.headlineLarge;

  // Modified Text Styles
  TextStyle? largeError() => Theme.of(this).textTheme.headlineSmall?.copyWith(color: DemoAppColors.errorTextColor);
}