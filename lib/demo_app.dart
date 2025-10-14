import 'package:flutter/material.dart';

import 'package:flutter_bloc_demo/presentation/auth/auth_wrapper.dart';
import 'package:flutter_bloc_demo/presentation/auth/cubit/auth_cubit.dart';
import 'package:flutter_bloc_demo/shared/router/guard.dart';
import 'package:flutter_bloc_demo/shared/router/router.dart';
import 'package:flutter_bloc_demo/shared/style/theme.dart';


class DemoApp extends StatelessWidget {
  DemoApp({super.key});

  static final _authCubit = AuthCubit();
  static final _authGuard = AuthGuard(_authCubit);
  final _appRouter = AppRouter(_authGuard);

  @override
  Widget build(BuildContext context) {
    return AuthWrapper(
      authCubit: _authCubit,
      appRouter: _appRouter,
      child: MaterialApp.router(
        title: 'Bloc Demo App',
        theme: DemoAppTheme.lightTheme,
        routerConfig: _appRouter.config(),
      ),
    );
  }
}