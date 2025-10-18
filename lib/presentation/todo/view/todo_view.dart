import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_bloc_demo/presentation/counter/cubit/counter_cubit.dart';
import 'package:flutter_bloc_demo/shared/components/base_scrollable_layout.dart';
import 'package:flutter_bloc_demo/shared/core/base/base_bloc_builder.dart';

class TodoView extends StatelessWidget {
  const TodoView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScrollableLayout(
      title: Text("Todo's"),
      child: BlocProvider(
        create: (_) => CounterCubit(),
        child: BaseBlocBuilder<CounterCubit, CounterState>(
          builder:(context, state) =>
            Center(
              child: Text(state.counterValue.toString()),
            ),
        ),
      ),
    );
  }
}