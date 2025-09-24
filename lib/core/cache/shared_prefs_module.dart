import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// SharedPreferences module.
@module
abstract class RegisterModule {
  /// SharedPreferences instance.
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();
}
