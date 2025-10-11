import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_bloc_demo/app_observer.dart';
import 'package:flutter_bloc_demo/demo_app.dart';

void main() {
  Bloc.observer = AppObserver();

  runApp(DemoApp());
}
