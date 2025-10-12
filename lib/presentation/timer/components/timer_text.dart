part of 'package:flutter_bloc_demo/presentation/timer/view/timer_view.dart';

class TimerText extends StatelessWidget {
  const TimerText({super.key});

  @override
  Widget build(BuildContext context) {
    final duration = context.select((TimerBloc bloc) => bloc.state.duration);
    final minutesStr =
        ((duration / 60) % 60).floor().toString().padLeft(2, '0');
    final secondsStr = (duration % 60).floor().toString().padLeft(2, '0');

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 24),
      child: Text(
        "$minutesStr:$secondsStr",
        style: context.headlineLarge(),
      ),
    );
  }
}