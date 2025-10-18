import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/annotations.dart';

import 'package:flutter_bloc_demo/presentation/counter/cubit/counter_cubit.dart';
import 'package:flutter_bloc_demo/presentation/counter/view/counter_view.dart';
import 'package:flutter_bloc_demo/shared/di/di_config.dart';

@RoutePage()
class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<CounterCubit>(),
      child: CounterView(),
    );
  }
}