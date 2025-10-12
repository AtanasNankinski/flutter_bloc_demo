import 'package:flutter_bloc_demo/data/services/ticker.dart';
import 'package:flutter_bloc_demo/domain/repository/timer_repository.dart';

class TimerRepositoryImpl implements TimerRepository {
  final Ticker _ticker;

  TimerRepositoryImpl(this._ticker);

  @override
  Stream<int> getTicker(int duration) {
    return _ticker.tick(duration);
  }
}