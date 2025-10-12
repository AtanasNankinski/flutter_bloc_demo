import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_bloc_demo/presentation/timer/cubit/timer_bloc.dart';
import 'package:flutter_bloc_demo/shared/components/base_scrollable_layout.dart';
import 'package:flutter_bloc_demo/shared/extentions/text.dart';

part 'package:flutter_bloc_demo/presentation/timer/components/timer_text.dart';
part 'package:flutter_bloc_demo/presentation/timer/components/timer_actions.dart';

class TimerView extends StatelessWidget {
  const TimerView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScrollableLayout(
      title: Text("Timer"),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TimerText(),
          TimerActions(),
        ],
      ),
    );
  }
}