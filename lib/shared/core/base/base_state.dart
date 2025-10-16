import 'package:flutter_bloc_demo/shared/error/error.dart';

class BaseState {
  final UiState uiState;
  final AppError? error;

  const BaseState(this.uiState, [this.error]);
}

enum UiState {
  loading,
  normal,
  error,
}