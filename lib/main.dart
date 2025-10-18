import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_bloc_demo/app_observer.dart';
import 'package:flutter_bloc_demo/demo_app.dart';
import 'package:flutter_bloc_demo/shared/di/di_config.dart';

void main() {
  configureDependencies();
  Bloc.observer = AppObserver();

  runApp(DemoApp());
}
