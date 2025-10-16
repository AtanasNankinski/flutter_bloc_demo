import 'package:flutter_bloc_demo/data/model/user.dart';

abstract class AuthRepository {
  Future<User?> login(String email, String password);
  Future<void> logout();
}