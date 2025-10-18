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
}