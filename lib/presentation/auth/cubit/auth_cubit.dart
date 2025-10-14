import 'package:equatable/equatable.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_demo/data/model/user.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthState(null, AuthStatus.normal));

  void onAction(AuthEvents action) {
    try {
      emit(state.copyWith(status: AuthStatus.loading));

      switch(action) {
        case LoginEvent():
          _login();
        case LogoutEvent():
          _logout();
      }
    } catch(e, st) {
      addError(e, st);
    }
  }

  void _login() async {
    final User user = User(
      "TestUser",
      "testuser@test.com",
      18
    );

    //await Future.delayed(Duration(seconds: 2));

    emit(state.copyWith(user: user, status: AuthStatus.normal));
  }

  void _logout() async {
    //await Future.delayed(Duration(seconds: 2));

    emit(AuthState(null, AuthStatus.normal));
  }

  @override
  void onError(Object error, StackTrace stackTrace) {
    emit(state.copyWith(status: AuthStatus.error));

    super.onError(error, stackTrace);
  }
}

class AuthState extends Equatable {
  final User? user;
  final AuthStatus status;

  const AuthState(this.user, this.status);

  bool isAuthenticated() => user != null;

  AuthState copyWith({
    User? user,
    AuthStatus? status,
  }) => AuthState(
    user ?? this.user,
    status ?? this.status
  );

  @override
  List<Object?> get props => [user, status];
}

enum AuthStatus {
  normal,
  loading,
  error,
}

sealed class AuthEvents {
  AuthEvents();
}

final class LoginEvent extends AuthEvents {
  LoginEvent();
}

final class LogoutEvent extends AuthEvents {
  LogoutEvent();
}