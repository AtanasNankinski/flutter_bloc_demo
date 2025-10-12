part of "timer_bloc.dart";

sealed class TimerState extends Equatable {
  final int duration;

  const TimerState(this.duration);

  @override
  List<Object?> get props => [duration];
}

final class TimerInitial extends TimerState {
  const TimerInitial(super.duration);

  @override
  String toString() {
    return "Timer Initial: ${super.duration}";
  }
}

final class TimerRunPause extends TimerState {
  const TimerRunPause(super.duration);

  @override
  String toString() {
    return "Timer Run Pause: ${super.duration}";
  }
}

final class TimerRunInProgress extends TimerState {
  const TimerRunInProgress(super.duration);

  @override
  String toString() {
    return "Timer Run In Progress: ${super.duration}";
  }
}

final class TimerRunComplete extends TimerState {
  const TimerRunComplete() : super(0);
}