part of 'counter_cubit.dart';

class CounterState extends BaseState with EquatableMixin {
  final int counterValue;

  const CounterState(this.counterValue, super.uiState, [super.error]);

  @override
  CounterState copyWith({int? counterValue, UiState? uiState, AppError? error}) => CounterState(
    counterValue ?? this.counterValue,
    uiState ?? this.uiState,
    error ?? this.error
  );
  
  @override
  List<Object?> get props => [counterValue, uiState, error];
}