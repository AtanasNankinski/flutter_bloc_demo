import 'package:flutter/material.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_bloc_demo/presentation/auth/cubit/auth_cubit.dart';
import 'package:flutter_bloc_demo/shared/router/router.dart';
import 'package:flutter_bloc_demo/shared/router/router.gr.dart';

class AuthWrapper extends StatelessWidget {
  final Widget child;
  final AuthCubit authCubit;
  final AppRouter appRouter;

  const AuthWrapper({super.key, required this.child, required this.authCubit, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: authCubit,
      child: BlocListener<AuthCubit, AuthState>(
        listenWhen: (previous, current) => previous != current,
        listener: (context, state) {
          // It is very important to use this router via the navigatorKey due to
          // the AuthWrapper being outside the AppRouter scope when used - a.k.a. above the MaterialApp.route
          final router = appRouter.navigatorKey.currentState!.context.router;

          if(state.user == null) {
            router.replaceAll([LoginRoute()]);
          } else if(state.user != null) {
            router.replaceAll([BottomNavigationRoute()]);
          }
        },
        child: child,
      ),
    );
  }
}