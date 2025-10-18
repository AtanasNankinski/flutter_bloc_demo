import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import 'package:flutter_bloc_demo/data/model/user.dart';
import 'package:flutter_bloc_demo/domain/repository/auth_repository.dart';
import 'package:flutter_bloc_demo/shared/core/base/base_cubit.dart';
import 'package:flutter_bloc_demo/shared/core/base/base_state.dart';
import 'package:flutter_bloc_demo/shared/error/error.dart';

part 'auth_state.dart';
part 'auth_event.dart';

@injectable
class AuthCubit extends BaseCubit<AuthState> {
  final AuthRepository _authRepository;

  AuthCubit(this._authRepository) : super(AuthState(null, UiState.normal));

  Future<void> onAction(AuthEvents action) async {
    await execute(() async {
      switch(action) {
        case LoginEvent(:var email ,:var password):
          await _login(email, password);
        case LogoutEvent():
          await _logout();
      }
    });
  }

  Future<void> _login(String email, String password) async {
    if(email.isEmpty || password.isEmpty) {
      throw InvalidCredentialsException();
    }
    final user = await _authRepository.login(email, password);

    emit(state.copyWith(user: user));
  }

  Future<void> _logout() async {
    await _authRepository.logout();

    emit(AuthState(null, state.uiState));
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
    emit(AuthState(state.user, UiState.normal, null));
  }
  
  @override
  void onLoading() {
    emit(state.copyWith(uiState: UiState.loading));
  }
}