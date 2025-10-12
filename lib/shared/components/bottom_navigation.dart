import 'package:flutter/material.dart';

import 'package:auto_route/auto_route.dart';

import 'package:flutter_bloc_demo/shared/router/router.dart';

@RoutePage()
class BottomNavigationPage extends StatelessWidget {
  const BottomNavigationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsScaffold(
      routes: [
        Routes.home.route,
        Routes.counter.route,
        Routes.timer.route,
        Routes.todo.route
      ],
      transitionBuilder: (_, child, animation) => FadeTransition(opacity: animation, child: child,),
      bottomNavigationBuilder: (_, router) => 
        BottomNavigationBar(
          currentIndex: router.activeIndex,
          onTap: router.setActiveIndex,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.numbers), label: "Counter"),
            BottomNavigationBarItem(icon: Icon(Icons.timer), label: "Timer"),
            BottomNavigationBarItem(icon: Icon(Icons.list), label: "Todo's")
          ],
        ),
    );
  }
}