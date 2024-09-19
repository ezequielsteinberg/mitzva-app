
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'PreferencesManager.dart';

class LoginStateProvider extends ChangeNotifier {
  final PreferencesManager _preferencesManager;

  LoginStateProvider(this._preferencesManager);

  void logout() {
    notifyListeners();
  }

  void login() {
    notifyListeners();
  }
}

final loginStateProvider = ChangeNotifierProvider(
      (ref) => LoginStateProvider(
    ref.watch(preferenceManagerProvider),
  ),
);