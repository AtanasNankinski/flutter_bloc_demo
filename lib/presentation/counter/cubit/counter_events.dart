part of 'counter_cubit.dart';

sealed class CounterUiEvents {
  CounterUiEvents();
}

final class IncrementEvent extends CounterUiEvents {
  IncrementEvent();
}

final class DecrementEvent extends CounterUiEvents {
  DecrementEvent();
}

final class ResetEvent extends CounterUiEvents {
  ResetEvent();
}

final class TestErrorEvent extends CounterUiEvents {
  TestErrorEvent();
}