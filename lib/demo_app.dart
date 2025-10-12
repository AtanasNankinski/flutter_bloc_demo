import 'package:flutter/material.dart';

import 'package:flutter_bloc_demo/shared/router/router.dart';
import 'package:flutter_bloc_demo/shared/style/theme.dart';


class DemoApp extends StatelessWidget {
  DemoApp({super.key});

  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Bloc Demo App',
      theme: DemoAppTheme.lightTheme,
      routerConfig: _appRouter.config(),
    );
  }
}