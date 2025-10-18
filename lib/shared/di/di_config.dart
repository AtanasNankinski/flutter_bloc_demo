import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'package:flutter_bloc_demo/shared/di/di_config.config.dart';
	
final getIt = GetIt.instance;  

@InjectableInit(  
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
void configureDependencies() => getIt.init();