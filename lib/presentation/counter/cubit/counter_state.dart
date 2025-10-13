part of 'counter_cubit.dart';

class CounterState extends Equatable {
  final int counterValue;
  final CounterStatus status;
  final String errorText;

  const CounterState(this.counterValue, this.status, this.errorText);

  CounterState copyWith({int? counterValue, CounterStatus? status, String? errorText}) => CounterState(
    counterValue ?? this.counterValue,
    status ?? this.status,
    errorText ?? this.errorText
  );
  
  @override
  List<Object?> get props => [counterValue, status, errorText];
}

enum CounterStatus {
  initial,
  loading,
  success,
  failure
}