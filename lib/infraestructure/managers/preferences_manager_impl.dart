import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:template/domain/managers/preferences_manager.dart';

const _KEY_USER_TOKEN = 'KEY_USER_TOKEN';

class PreferencesManagerImpl extends PreferencesManager {
  final SharedPreferences sharedPreferences;

  PreferencesManagerImpl({required this.sharedPreferences});

  @override
  String getToken() {
    final String? token = sharedPreferences.getString(_KEY_USER_TOKEN);
    return token ?? '';
  }

  @override
  Future<void> saveToken({required String token}) async {
    await sharedPreferences.setString(_KEY_USER_TOKEN, token);
  }
}

final sharedPreferencesProvider = Provider<SharedPreferences>(
  ((ref) => throw UnimplementedError()),
);

final preferenceManagerProvider = Provider<PreferencesManager>(
  (ref) => PreferencesManagerImpl(
    sharedPreferences: ref.watch(sharedPreferencesProvider),
  ),
);
