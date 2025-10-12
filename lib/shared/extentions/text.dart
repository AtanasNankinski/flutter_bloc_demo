import 'package:flutter/material.dart';

extension TextExtention on BuildContext {
  TextStyle? bodySmall() => Theme.of(this).textTheme.bodySmall;
  TextStyle? bodyMedium() => Theme.of(this).textTheme.bodyMedium;
  TextStyle? bodyLarge() => Theme.of(this).textTheme.bodyLarge;
  TextStyle? headlineSmall() => Theme.of(this).textTheme.headlineSmall;
  TextStyle? headlineMedium() => Theme.of(this).textTheme.headlineMedium;
  TextStyle? headlineLarge() => Theme.of(this).textTheme.headlineLarge;
}