import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_bloc_demo/data/repository/auth_repository_impl.dart';
import 'package:flutter_bloc_demo/presentation/auth/auth_wrapper.dart';
import 'package:flutter_bloc_demo/presentation/auth/cubit/auth_cubit.dart';
import 'package:flutter_bloc_demo/shared/core/error/error_wrapper.dart';
import 'package:flutter_bloc_demo/shared/core/loading/loading_wrapper.dart';
import 'package:flutter_bloc_demo/shared/router/guard.dart';
import 'package:flutter_bloc_demo/shared/router/router.dart';
import 'package:flutter_bloc_demo/shared/style/theme.dart';


class DemoApp extends StatelessWidget {
  DemoApp({super.key});

  static final _authRepository = AuthRepositoryImpls();
  static final _authCubit = AuthCubit(_authRepository);
  static final _authGuard = AuthGuard(_authCubit);
  final _appRouter = AppRouter(_authGuard);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ErrorCubit>(
          create: (_) => ErrorCubit(),
        ),
        BlocProvider<LoadingCubit>(
          create: (_) => LoadingCubit(),
        ),
      ],
      child: AuthWrapper(
        authCubit: _authCubit,
        appRouter: _appRouter,
        child: MaterialApp.router(
          title: 'Bloc Demo App',
          theme: DemoAppTheme.lightTheme,
          routerConfig: _appRouter.config(),
          builder: (context, child) => 
            LoadingWrapper(
              child: ErrorWrapper(
                child: child,
              ),
            )
        ),
      ),
    );
  }
}