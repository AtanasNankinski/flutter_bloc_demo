import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';

@RoutePage()
class FirstNestedPage extends StatelessWidget {
  const FirstNestedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("First Nested View - WIP"),
    );
  }
}