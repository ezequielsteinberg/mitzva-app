import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:template/config/navigation/app_router.dart';
import 'package:template/infraestructure/managers/preferences_manager_impl.dart';
import 'package:template/src/core/Logger.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;

const _DOTENV_BASE_FOLDER = 'assets/env/';
const _TRANSLATIONS_PATH = 'assets/translations';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  String flavor = String.fromEnvironment('FLAVOR', defaultValue: 'development');
  final fileName = '$_DOTENV_BASE_FOLDER.env.$flavor';
  await dotenv.load(fileName: fileName);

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
      routerConfig: ref.watch(appRouterProvider).router,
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
