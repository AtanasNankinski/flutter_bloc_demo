import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import 'package:flutter_bloc_demo/domain/repository/testing_repository.dart';
import 'package:flutter_bloc_demo/shared/core/base/base_cubit.dart';
import 'package:flutter_bloc_demo/shared/core/base/base_state.dart';
import 'package:flutter_bloc_demo/shared/error/error.dart';

part 'counter_state.dart';
part 'counter_events.dart';

@injectable
class CounterCubit extends BaseCubit<CounterState> {
  final TestingRepository _testingRepository;

  CounterCubit(this._testingRepository) : super(CounterState(0, UiState.normal));

  Future<void> onAction(CounterUiEvents action) async {
    await execute(() async {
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
    });
  }

  void _incrementCounter() => emit(state.copyWith(counterValue: state.counterValue + 1));

  void _decrementCounter() => emit(state.copyWith(counterValue: state.counterValue - 1));

  void _resetCounter() => emit(state.copyWith(counterValue: 0));

  Future<void> _testError() async => await _testingRepository.errorRoulette();

  @override
  void onError(Object error, StackTrace stackTrace) {
    emit(state.copyWith(uiState: UiState.error, error: AppError.fromException(error)));

    super.onError(error, stackTrace);
  }
  
  @override
  void onActionCompleted() {
    emit(CounterState(state.counterValue, UiState.normal, null));
  }
  
  @override
  void onLoading() {
    emit(state.copyWith(uiState: UiState.loading));
  }
}