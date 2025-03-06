import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:template/presentation/flows/detail/nav/detail_router.dart';
import 'package:template/presentation/flows/error_page/nav/error_router.dart';
import 'package:template/presentation/flows/home/nav/home_router.dart';

class AppRouter {
  final Ref ref;

  AppRouter({required this.ref});

  final router = GoRouter(
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: '/',
        redirect: (context, state) => state.namedLocation(
          HomeRouter.homeRouteName,
        ),
      ),
      HomeRouter.getRoute(),
      DetailRouter.getRoute(),
    ],
    errorPageBuilder: (context, state) => ErrorNav.getErrorPage(
      exception: state.error,
    ),
  );
}

final appRouterProvider = Provider(
  (ref) => AppRouter(ref: ref),
);
