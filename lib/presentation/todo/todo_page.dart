import 'package:flutter/material.dart';

import 'package:auto_route/auto_route.dart';

import 'package:flutter_bloc_demo/presentation/todo/view/todo_view.dart';

@RoutePage()
class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return TodoView();
  }
}