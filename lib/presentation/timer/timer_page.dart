import 'package:flutter/material.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_bloc_demo/data/repository/timer_repository_impls.dart';
import 'package:flutter_bloc_demo/data/services/ticker.dart';
import 'package:flutter_bloc_demo/domain/repository/timer_repository.dart';
import 'package:flutter_bloc_demo/presentation/timer/cubit/timer_bloc.dart';
import 'package:flutter_bloc_demo/presentation/timer/view/timer_view.dart';

@RoutePage()
class TimerPage extends StatelessWidget {
  const TimerPage({super.key});

  //TODO Implement dependency injection
  static final  Ticker _ticker = Ticker();
  static final TimerRepository _repository = TimerRepositoryImpl(_ticker);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TimerBloc(_repository),
      child: TimerView(),
    );
  }
}