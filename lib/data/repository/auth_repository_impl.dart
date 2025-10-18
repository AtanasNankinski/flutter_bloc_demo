import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

import 'package:flutter_bloc_demo/shared/utils/common.dart';
import 'package:flutter_bloc_demo/data/model/user.dart';
import 'package:flutter_bloc_demo/domain/repository/auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpls implements AuthRepository {
  @override
  Future<User?> login(String email, String password) async {
    return await Future.delayed(Duration(milliseconds: AppUtils.delayDurationMilliseconds), () {
      final generatedUuid = Uuid().v4();

      return User(
        generatedUuid,
        "Test User",
        email,
        18
      );
    });
  }

  @override
  Future<void> logout() async {
    await Future.delayed(Duration(milliseconds: AppUtils.delayDurationMilliseconds));
  }
}