import 'package:go_router/go_router.dart';
import 'package:template/presentation/flows/mesa/ui/mesa_screen.dart';

class MesaRouter {
  static const String mesaRouteName = 'mesa';

  static GoRoute getRoute() {
    return GoRoute(
      path: '/mesa',
      name: mesaRouteName,
      builder: (context, state) => const MesaScreen(),
    );
  }
}
