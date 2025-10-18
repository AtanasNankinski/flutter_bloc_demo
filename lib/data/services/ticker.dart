import 'package:injectable/injectable.dart';

@LazySingleton()
class Ticker {
  Ticker();

  Stream<int> tick(int duration) {
    return Stream.periodic(
      Duration(seconds: 1),
      (x) => duration - x - 1,
    ).take(duration);
  }
}