import 'package:flutter/material.dart';

import 'package:flutter_bloc_demo/shared/style/colors.dart';

extension TextExtention on BuildContext {
  // Default Theme Text Styles
  TextStyle? get bodySmall => Theme.of(this).textTheme.bodySmall;
  TextStyle? get bodyMedium => Theme.of(this).textTheme.bodyMedium;
  TextStyle? get bodyLarge => Theme.of(this).textTheme.bodyLarge;
  TextStyle? get headlineSmall => Theme.of(this).textTheme.headlineSmall;
  TextStyle? get headlineMedium => Theme.of(this).textTheme.headlineMedium;
  TextStyle? get headlineLarge => Theme.of(this).textTheme.headlineLarge;

  // Modified Text Styles
  TextStyle? get largeError => Theme.of(this).textTheme.headlineSmall?.copyWith(color: DemoAppColors.errorTextColor);
}