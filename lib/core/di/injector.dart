import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:vidavo/core/di/injector.config.dart';

final GetIt _getIt = GetIt.instance;

/// Configure for getIt dependency.
@InjectableInit(initializerName: r'$initGetIt', preferRelativeImports: true)
Future<void> configureDependencies() async => _getIt.$initGetIt();
