import 'package:equatable/equatable.dart';

import 'package:flutter_bloc_demo/shared/core/base/base_cubit.dart';
import 'package:flutter_bloc_demo/shared/core/base/base_state.dart';
import 'package:flutter_bloc_demo/shared/error/error.dart';

class HomeCubit extends BaseCubit<HomeState> {
  HomeCubit() : super(HomeState(
    "Home Screen",
    "",
    UiState.normal
  ));

  Future<void> onAction(HomeUiEvents action) async {
    await execute(() async {
      switch(action) {
        case HomeUiEvents.setTextOne:
          _setTextOne();
        case HomeUiEvents.resetTextOne:
          _resetTextOne();
      }
    });
  }

  void _setTextOne() => emit(state.copyWith(exampleTextOne: "Example text one is set!"));

  void _resetTextOne() => emit(state.copyWith(exampleTextOne: ""));
  
  @override
  void onActionCompleted() {
    emit(state.copyWith(uiState: UiState.normal));
  }
  
  @override
  void onLoading() {
    emit(state.copyWith(uiState: UiState.loading));
  }
}

class HomeState extends BaseState with EquatableMixin {
  final String mainText;
  final String exampleTextOne;

  const HomeState(
    this.mainText,
    this.exampleTextOne,
    super.uiState,
    [super.error]
  );

  HomeState copyWith({String? mainText, String? exampleTextOne, UiState? uiState, AppError? error}) {
    return HomeState(
      mainText ?? this.mainText,
      exampleTextOne ?? this.exampleTextOne,
      uiState ?? this.uiState,
      error ?? this.error
    );
  }
  
  @override
  List<Object?> get props => [mainText, exampleTextOne, super.uiState, super.uiState];
}

enum HomeUiEvents {
  setTextOne,
  resetTextOne,
}