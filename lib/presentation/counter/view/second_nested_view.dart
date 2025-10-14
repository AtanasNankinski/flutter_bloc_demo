import 'package:flutter/material.dart';

import 'package:auto_route/auto_route.dart';

@RoutePage()
class SecondNestedPage extends StatelessWidget {
  const SecondNestedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("Second Nested View - WIP"),
    );
  }
}