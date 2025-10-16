import 'package:uuid/uuid.dart';

class User {
  final String uuid;
  final String username;
  final String email;
  final int age;

  User(this.uuid, this.username, this.email, this.age);
}