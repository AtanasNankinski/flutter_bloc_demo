// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i7;
import 'package:flutter_bloc_demo/presentation/counter/counter_page.dart'
    as _i2;
import 'package:flutter_bloc_demo/presentation/counter/view/first_nested_view.dart'
    as _i3;
import 'package:flutter_bloc_demo/presentation/counter/view/second_nested_view.dart'
    as _i5;
import 'package:flutter_bloc_demo/presentation/home/home_page.dart' as _i4;
import 'package:flutter_bloc_demo/presentation/todo/todo_page.dart' as _i6;
import 'package:flutter_bloc_demo/shared/components/bottom_navigation.dart'
    as _i1;

/// generated route for
/// [_i1.BottomNavigationPage]
class BottomNavigationRoute extends _i7.PageRouteInfo<void> {
  const BottomNavigationRoute({List<_i7.PageRouteInfo>? children})
    : super(BottomNavigationRoute.name, initialChildren: children);

  static const String name = 'BottomNavigationRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i1.BottomNavigationPage();
    },
  );
}

/// generated route for
/// [_i2.CounterPage]
class CounterRoute extends _i7.PageRouteInfo<void> {
  const CounterRoute({List<_i7.PageRouteInfo>? children})
    : super(CounterRoute.name, initialChildren: children);

  static const String name = 'CounterRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i2.CounterPage();
    },
  );
}

/// generated route for
/// [_i3.FirstNestedPage]
class FirstNestedRoute extends _i7.PageRouteInfo<void> {
  const FirstNestedRoute({List<_i7.PageRouteInfo>? children})
    : super(FirstNestedRoute.name, initialChildren: children);

  static const String name = 'FirstNestedRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i3.FirstNestedPage();
    },
  );
}

/// generated route for
/// [_i4.HomePage]
class HomeRoute extends _i7.PageRouteInfo<void> {
  const HomeRoute({List<_i7.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i4.HomePage();
    },
  );
}

/// generated route for
/// [_i5.SecondNestedPage]
class SecondNestedRoute extends _i7.PageRouteInfo<void> {
  const SecondNestedRoute({List<_i7.PageRouteInfo>? children})
    : super(SecondNestedRoute.name, initialChildren: children);

  static const String name = 'SecondNestedRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i5.SecondNestedPage();
    },
  );
}

/// generated route for
/// [_i6.TodoPage]
class TodoRoute extends _i7.PageRouteInfo<void> {
  const TodoRoute({List<_i7.PageRouteInfo>? children})
    : super(TodoRoute.name, initialChildren: children);

  static const String name = 'TodoRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i6.TodoPage();
    },
  );
}
