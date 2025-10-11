import 'package:flutter/material.dart';

import 'package:flutter_bloc_demo/shared/router/router.dart';


class DemoApp extends StatelessWidget {
  DemoApp({super.key});

  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Bloc Demo App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: _appRouter.config(),
    );
  }
}