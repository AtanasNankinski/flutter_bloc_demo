import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterState(0));

  void onAction(CounterUiEvents action) {
    switch(action) {
      
      case CounterUiEvents.incrementCounter:
        _incrementCounter();
      case CounterUiEvents.decrementCounter:
        _decrementCounter();
      case CounterUiEvents.resetCounter:
        _resetCounter();
    }
  }

  void _incrementCounter() => emit(state.copyWith(state.counterValue + 1));

  void _decrementCounter() => emit(state.copyWith(state.counterValue - 1));

  void _resetCounter() => emit(state.copyWith(0));
}

class CounterState extends Equatable {
  final int counterValue;

  const CounterState(this.counterValue);

  CounterState copyWith(int? counterValue) => CounterState(counterValue ?? this.counterValue);
  
  @override
  List<Object?> get props => [counterValue];
}

enum CounterUiEvents {
  incrementCounter,
  decrementCounter,
  resetCounter,
}