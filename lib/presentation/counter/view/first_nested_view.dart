import 'package:flutter/material.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_bloc_demo/presentation/counter/cubit/counter_cubit.dart';
import 'package:flutter_bloc_demo/shared/core/base/base_bloc_builder.dart';
import 'package:flutter_bloc_demo/shared/core/base/base_state.dart';

@RoutePage()
class FirstNestedPage extends StatelessWidget {
  const FirstNestedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseBlocBuilder<CounterCubit, CounterState>(
      builder: (context, state) => Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: () async {
              await context.read<CounterCubit>().onAction(TestErrorEvent());
            }, 
            child: (state.uiState == UiState.loading || state.uiState == UiState.normal) ? Text("Test Error") : Text("Got One!"),
          ),
        ],
      ),
    );
  }
}