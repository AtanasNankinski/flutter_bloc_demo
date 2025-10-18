import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';

import 'package:flutter_bloc_demo/presentation/auth/cubit/auth_cubit.dart';
import 'package:flutter_bloc_demo/shared/router/router.gr.dart';

//TODO Implement DI when solution for weird behavior is found
class AuthGuard extends AutoRouteGuard {
  final AuthCubit authCubit;

  AuthGuard(this.authCubit);

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if(authCubit.state.isAuthenticated()) {
      resolver.next();
    } else {
      router.replaceAll([LoginRoute()]);
    }
  }
}