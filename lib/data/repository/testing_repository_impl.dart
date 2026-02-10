import 'dart:math';

import 'package:injectable/injectable.dart';

import 'package:flutter_bloc_demo/domain/repository/testing_repository.dart';
import 'package:flutter_bloc_demo/shared/error/error.dart';
import 'package:flutter_bloc_demo/shared/utils/common.dart';

@LazySingleton(as: TestingRepository)
class TestingRepositoryImpl extends TestingRepository {
  @override
  Future<void> errorRoulette() async {
    await Future.delayed(Duration(milliseconds: AppUtils.delayDurationMilliseconds));

    final random = Random();
    bool randomBool = random.nextBool();

    if(randomBool) {
      throw TestException();
    }
  }

   void test() {
    List<User> users = [
      User('1', "test1", "test1@test", 16),
      User('2', "test2", "test2@test", 17),
      User('3', "test3", "test3@test", 18),
      User('4', "test4", "test4@test", 19),
      User('5', "test5", "test5@test", 20),
    ];

    final newUsers = users.map(
      (user) {
        return User(user.uuid, user.username, user.email, 20);
      },
    ).toList();

    final foldedUsers = users.fold("", (str, user) {
      return str + user.uuid;
    });

    print(users);
    print("############################");
    print(newUsers);
    print(foldedUsers);
  }
}

class User {
  final String uuid;
  final String username;
  final String email;
  final int age;

  User(this.uuid, this.username, this.email, this.age);

  User copyWith({
    String? uuid,
    String? username, 
    String? email, 
    int? age
  }) => User(
    uuid ?? this.uuid,
    username ?? this.username,
    email ?? this.email,
    age ?? this.age
  );

  @override
  String toString() {
    return "User(uuid: $uuid, username: $username, email: $email, age: $age)";
  }
}