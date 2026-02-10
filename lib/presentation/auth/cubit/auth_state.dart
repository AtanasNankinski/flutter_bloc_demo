part of 'auth_cubit.dart';

class AuthState extends BaseState with EquatableMixin {
  final User? user;

  const AuthState(this.user, super.uiState, [super.error]);

  bool isAuthenticated() => user != null;

  @override
  AuthState copyWith({
    User? user,
    UiState? uiState,
    AppError? error,
  }) => AuthState(
    user ?? this.user,
    uiState ?? this.uiState,
    error ?? this.error
  );

  @override
  List<Object?> get props => [user, uiState];
}