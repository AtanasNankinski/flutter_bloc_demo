import 'package:flutter/material.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_bloc_demo/presentation/timer/cubit/timer_bloc.dart';
import 'package:flutter_bloc_demo/presentation/timer/view/timer_view.dart';
import 'package:flutter_bloc_demo/shared/di/di_config.dart';

@RoutePage()
class TimerPage extends StatelessWidget {
  const TimerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<TimerBloc>(),
      child: TimerView(),
    );
  }
}