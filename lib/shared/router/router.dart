import 'package:flutter/material.dart';

import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';

import 'package:flutter_bloc_demo/shared/router/guard.dart';
import 'package:flutter_bloc_demo/shared/router/router.gr.dart';

//TODO Implement DI when solution for weird behavior is found
@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  final AuthGuard authGuard;

  AppRouter(this.authGuard);

  @override
  List<AutoRoute> get routes => [
    AutoRoute(path: Routes.login.path, page: LoginRoute.page, initial: true,),
    AutoRoute(
      path: Routes.loggedIn.path,
      page: BottomNavigationRoute.page,
      children: [
        RedirectRoute(path: Routes.home.path, redirectTo: Routes.home.path),
        AutoRoute(path: Routes.home.path, page: HomeRoute.page),
        AutoRoute(
          path: Routes.counter.path,
          page: CounterRoute.page,
          children: [
            RedirectRoute(path: "", redirectTo: Routes.firstNested.path),
            AutoRoute(path: Routes.firstNested.path, page: FirstNestedRoute.page),
            AutoRoute(path: Routes.secondNested.path, page: SecondNestedRoute.page)
          ],
        ),
        AutoRoute(path: Routes.timer.path, page: TimerRoute.page),
        AutoRoute(path: Routes.todo.path, page: TodoRoute.page)
      ],
      guards: [authGuard]
    ),
  ];
}

enum Routes {
  loggedIn("/", BottomNavigationRoute()),
  login("/login", LoginRoute()),
  home("home", HomeRoute()),
  counter("counter", CounterRoute()),
  timer("timer", TimerRoute()),
  todo("todo", TodoRoute()),
  firstNested("first_nested", FirstNestedRoute()),
  secondNested("second_nested", SecondNestedRoute());

  final String path;
  final PageRouteInfo route;

  const Routes(this.path, this.route);

  Future<T?> push<T>(BuildContext context) => context.router.push(route);

  Future<T?> replace<T>(BuildContext context) => context.router.replace(route);

  Future<void> replaceAll<T>(BuildContext context) => context.router.replaceAll([route]);
}