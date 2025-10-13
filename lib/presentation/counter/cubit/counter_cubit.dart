import 'dart:math';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'counter_state.dart';
part 'counter_events.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterState(0, CounterStatus.initial, ""));

  Future<void> onAction(CounterUiEvents action) async {
    try {
      switch(action) {
        case IncrementEvent():
          _incrementCounter();
        case DecrementEvent():
          _decrementCounter();
        case ResetEvent():
          _resetCounter();
        case TestErrorEvent():
          await _testError();
      }
    } catch(e, st) {
      addError(e, st);
    }
  }

  void _incrementCounter() => emit(state.copyWith(counterValue: state.counterValue + 1));

  void _decrementCounter() => emit(state.copyWith(counterValue: state.counterValue - 1));

  void _resetCounter() => emit(state.copyWith(counterValue: 0));

  Future<void> _testError() async {
    emit(state.copyWith(status: CounterStatus.loading));

    if(state.errorText.isNotEmpty) {
      emit(state.copyWith(errorText: ""));
    }

    await Future.delayed(Duration(seconds: 3));

    final random = Random();
    bool randomBool = random.nextBool();

    if(randomBool) {
      throw Exception("Test Error Text!");
    }

    emit(state.copyWith(status: CounterStatus.success));
  }

  @override
  void onError(Object error, StackTrace stackTrace) {
    emit(state.copyWith(status: CounterStatus.failure, errorText: error.toString()));

    super.onError(error, stackTrace);
  }
}