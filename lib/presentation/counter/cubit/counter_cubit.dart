import 'package:equatable/equatable.dart';
import 'package:flutter_bloc_demo/data/repository/testing_repository_impl.dart';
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

  void test() => TestingRepositoryImpl().test();
}