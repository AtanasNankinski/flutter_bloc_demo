import 'package:flutter/material.dart';

import 'package:flutter_bloc_demo/shared/components/base_scrollable_layout.dart';

class TodoView extends StatelessWidget {
  const TodoView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScrollableLayout(
      title: Text("Todo's"),
      child: Center(
        child: Text("WIP"),
      ),
    );
  }
}