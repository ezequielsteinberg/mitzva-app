abstract class PreferencesManager {
  Future<void> saveToken({required String token});

  String getToken();
}
