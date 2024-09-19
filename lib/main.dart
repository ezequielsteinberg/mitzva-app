import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:template/src/core/Logger.dart';
import 'package:template/src/core/managers/PreferencesManager.dart';
import 'package:template/src/core/navigation/NavigationManager.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;

const _DOTENV_DEBUG = 'assets/env/.env.debug';
const _DOTENV_RELEASE = 'assets/env/.env.release';
const _TRANSLATIONS_PATH = 'assets/translations';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: kReleaseMode ? _DOTENV_RELEASE : _DOTENV_DEBUG);
  await EasyLocalization.ensureInitialized();
  final sharedPreferences = await SharedPreferences.getInstance();

  runApp(
    _setupRiverpod(
      easyLocalization: _setupEasyLocalization(
        app: const MyApp(),
      ),
      sharedPreferences: sharedPreferences,
    ),
  );
}

Widget _setupRiverpod({
  required Widget easyLocalization,
  required SharedPreferences sharedPreferences,
}) {
  return ProviderScope(
    observers: [
      Logger(),
    ],
    overrides: [sharedPreferencesProvider.overrideWithValue(sharedPreferences)],
    child: easyLocalization,
  );
}

Widget _setupEasyLocalization({required Widget app}) {
  return EasyLocalization(
    supportedLocales: const [
      Locale('es', 'ES'),
      Locale('en', 'US'),
    ],
    path: _TRANSLATIONS_PATH,
    fallbackLocale: const Locale('es', 'ES'),
    child: app,
  );
}

class MyApp extends HookConsumerWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      routerConfig: ref.watch(myRouterProvider).router,
      debugShowCheckedModeBanner: !kReleaseMode,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      title: 'title'.tr(),
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
    );
  }
}
