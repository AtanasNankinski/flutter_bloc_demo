part of 'package:flutter_bloc_demo/presentation/timer/view/timer_view.dart';

class TimerActions extends StatelessWidget {
  const TimerActions({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimerBloc, TimerState>(
    buildWhen: (prev, next) => prev.runtimeType != next.runtimeType,
    builder: (context, state) =>
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ...switch(state) {
            TimerInitial() => [
              FloatingActionButton(
                onPressed: () => context.read<TimerBloc>().add(TimerStarted(duration: state.duration)), 
                child: Icon(Icons.play_arrow),
              ),
            ],
            TimerRunPause() => [
              FloatingActionButton(
                onPressed: () => context.read<TimerBloc>().add(TimerResumed()), 
                child: Icon(Icons.play_arrow),
              ),
              FloatingActionButton(
                onPressed: () => context.read<TimerBloc>().add(TimerReset()), 
                child: Icon(Icons.replay),
              ),
            ],
            TimerRunInProgress() => [
              FloatingActionButton(
                onPressed: () => context.read<TimerBloc>().add(TimerPaused()), 
                child: Icon(Icons.pause),
              ),
              FloatingActionButton(
                onPressed: () => context.read<TimerBloc>().add(TimerReset()), 
                child: Icon(Icons.replay),
              ),
            ],
            TimerRunComplete() => [
              FloatingActionButton(
                onPressed: () => context.read<TimerBloc>().add(TimerReset()), 
                child: Icon(Icons.replay),
              ),
            ],
          }
        ],
      ),
    );
  }
}