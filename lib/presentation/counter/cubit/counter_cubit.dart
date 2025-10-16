import 'dart:math';

import 'package:equatable/equatable.dart';

import 'package:flutter_bloc_demo/shared/core/base/base_cubit.dart';
import 'package:flutter_bloc_demo/shared/core/base/base_state.dart';
import 'package:flutter_bloc_demo/shared/error/error.dart';
import 'package:flutter_bloc_demo/shared/utils/common.dart';

part 'counter_state.dart';
part 'counter_events.dart';

class CounterCubit extends BaseCubit<CounterState> {
  CounterCubit() : super(CounterState(0, UiState.normal));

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

  Future<void> _testError() async {
    await Future.delayed(Duration(milliseconds: AppUtils.delayDurationMilliseconds));

    final random = Random();
    bool randomBool = random.nextBool();

    if(randomBool) {
      throw TestException();
    }
  }

  @override
  void onError(Object error, StackTrace stackTrace) {
    final exception = DemoAppException.generate(error);
    final appError = AppError(exception.getTitle(exception as ExceptionDataMixin) ?? "", exception.getDescription(exception as ExceptionDataMixin) ?? "");
    emit(state.copyWith(uiState: UiState.error, error: appError));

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