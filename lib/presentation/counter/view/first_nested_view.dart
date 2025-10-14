import 'package:flutter/material.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_bloc_demo/presentation/counter/cubit/counter_cubit.dart';
import 'package:flutter_bloc_demo/shared/extentions/text.dart';

@RoutePage()
class FirstNestedPage extends StatelessWidget {
  const FirstNestedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CounterCubit, CounterState>(
      builder: (context, state) =>
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ...switch(state.status) {
                CounterStatus.initial => [
                  ElevatedButton(
                    onPressed: () async {
                      await context.read<CounterCubit>().onAction(TestErrorEvent());
                    }, 
                    child: Text("Test Error"),
                  ),
                ],
                CounterStatus.loading => [
                  CircularProgressIndicator(),
                ],
                CounterStatus.success => [
                  ElevatedButton(
                    onPressed: () async {
                      await context.read<CounterCubit>().onAction(TestErrorEvent());
                    }, 
                    child: Text("Try Again?"),
                  ),
                ],
                CounterStatus.failure => [
                  ElevatedButton(
                    onPressed: () async {
                      await context.read<CounterCubit>().onAction(TestErrorEvent());
                    }, 
                    child: Text("Got One!"),
                  ),
                  Text("Error Message: ${state.errorText}", style: context.largeError(),),
                ],
              },
          ],
        ),
    );
  }
}