part of 'auth_cubit.dart';

sealed class AuthEvents {
  AuthEvents();
}

final class LoginEvent extends AuthEvents {
  final String email;
  final String password;

  LoginEvent(this.email, this.password);
}

final class LogoutEvent extends AuthEvents {
  LogoutEvent();
}