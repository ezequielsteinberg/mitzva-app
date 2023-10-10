import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _KEY_USER_TOKEN = "KEY_USER_TOKEN";

class PreferencesManager {
  late SharedPreferences _sharedPreferences;

  PreferencesManager(SharedPreferences sharedPreferences) {
    _sharedPreferences = sharedPreferences;
  }

  Future saveUserToken(String token) async {
    _sharedPreferences.setString(_KEY_USER_TOKEN, token);
  }

  String getUserToken() {
    final String? token = _sharedPreferences.getString(_KEY_USER_TOKEN);
    return token ?? "";
  }
}

final sharedPreferencesProvider = Provider<SharedPreferences>(
  ((ref) => throw UnimplementedError()),
);

final preferenceManagerProvider = Provider(
  (ref) => PreferencesManager(
    ref.watch(sharedPreferencesProvider),
  ),
);
