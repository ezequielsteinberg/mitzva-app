import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../flows/detail/ui/DetailPage.dart';
import '../../flows/error/ErrorPage.dart';
import '../../flows/home/ui/HomePage.dart';
import '../managers/LoginStateProvider.dart';

enum Pages {
  HOME,
  DETAIL,
}

extension PagesExt on Pages {
  String getPath() {
    switch (this) {
      case Pages.HOME:
        return '/Home';
      default:
        return 'Detail/:id';
    }
  }

  String getKey() {
    switch (this) {
      case Pages.HOME:
        return 'Home';
      default:
        return 'Detail';
    }
  }
}

const String rootRouteName = 'root';

class MyRouter {
  late Ref ref;

  MyRouter(this.ref);

  // 2
  late final router = GoRouter(
    refreshListenable: ref.watch(loginStateProvider),
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        name: rootRouteName,
        path: '/',
        redirect: (context, state) => state.namedLocation(Pages.HOME.getKey()),
      ),
      GoRoute(
        name: Pages.HOME.getKey(),
        path: Pages.HOME.getPath(),
        pageBuilder: (context, state) => MaterialPage<void>(
          key: state.pageKey,
          child: HomePage(),
        ),
        routes: [
          GoRoute(
            name: Pages.DETAIL.getKey(),
            path: Pages.DETAIL.getPath(),
            pageBuilder: (context, state) {
              final id = state.pathParameters['id'];
              if (id != null) {
                return MaterialPage<void>(
                  key: state.pageKey,
                  child: DetailPage(
                    id: int.parse(id),
                  ),
                );
              } else {
                return MaterialPage<void>(
                  key: state.pageKey,
                  child: ErrorPage(error: state.error),
                );
              }
            },
          ),
        ],
      ),
    ],
    errorPageBuilder: (context, state) => MaterialPage<void>(
      key: state.pageKey,
      child: ErrorPage(error: state.error),
    ),
  );
}

final myRouterProvider = Provider(
  (ref) => MyRouter(ref),
);
