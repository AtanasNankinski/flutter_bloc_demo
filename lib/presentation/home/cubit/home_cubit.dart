import 'package:equatable/equatable.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeState(
    mainText: "Home Screen",
    exampleTextOne: "",
  ));

  void onAction(HomeUiEvents action) {
    switch(action) {
      case HomeUiEvents.setTextOne:
        _setTextOne();
      case HomeUiEvents.resetTextOne:
        _resetTextOne();
    }
  }

  void _setTextOne() => emit(state.copyWith(exampleTextOne: "Example text one is set!"));

  void _resetTextOne() => emit(state.copyWith(exampleTextOne: ""));
}

class HomeState extends Equatable {
  final String mainText;
  final String exampleTextOne;

  const HomeState({
    required this.mainText,
    required this.exampleTextOne,
  });

  HomeState copyWith({String? mainText, String? exampleTextOne, int? counterValue}) {
    return HomeState(
      mainText: mainText ?? this.mainText,
      exampleTextOne: exampleTextOne ?? this.exampleTextOne,
    );
  }
  
  @override
  List<Object?> get props => [mainText, exampleTextOne];
}

enum HomeUiEvents {
  setTextOne,
  resetTextOne,
}