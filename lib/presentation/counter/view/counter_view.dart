import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_demo/presentation/counter/cubit/counter_cubit.dart';
import 'package:flutter_bloc_demo/shared/components/base_scrollable_layout.dart';
import 'package:flutter_bloc_demo/shared/extentions/iterable.dart';
import 'package:flutter_bloc_demo/shared/router/router.dart';

class CounterView extends StatelessWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    final stateNotifier = context.read<CounterCubit>();

    return BaseScrollableLayout(
      padding: EdgeInsets.all(16),
      title: Text("Counter"),
      child: BlocBuilder<CounterCubit, CounterState>(
        builder:(context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Text("Counter: ${state.counterValue.toString()}"),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      stateNotifier.onAction(CounterUiEvents.incrementCounter);
                    },
                    child: Text("+"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      stateNotifier.onAction(CounterUiEvents.resetCounter);
                    },
                    child: Text("Reset"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      stateNotifier.onAction(CounterUiEvents.decrementCounter);
                    },
                    child: Text("-"),
                  ),
                ],
              ),
              Divider(height: 2,),
              Expanded(
                child: AutoRouter(),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Routes.firstNested.replace(context);
                    },
                    child: Text("First Nested Page"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Routes.secondNested.replace(context);
                    },
                    child: Text("Second Nested Page"),
                  ),
                ],
              ),
            ].divideWith(SizedBox(height: 16,)).toList()
          );
        },
      ),
    );
  }
}