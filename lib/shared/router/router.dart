import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc_demo/shared/router/router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      path: Routes.innitial.path,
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
      initial: true
    ),
  ];
}

enum Routes {
  innitial("/", BottomNavigationRoute()),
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
}