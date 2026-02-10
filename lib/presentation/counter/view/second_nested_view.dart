import 'package:flutter/material.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_demo/presentation/counter/cubit/counter_cubit.dart';

@RoutePage()
class SecondNestedPage extends StatelessWidget {
  const SecondNestedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Second Nested View - WIP"),
        ElevatedButton(
          onPressed: () => context.read<CounterCubit>().test(),
          child: Text("Test"),
        ),
      ],
    );
  }
}