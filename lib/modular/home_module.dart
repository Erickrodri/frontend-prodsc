import 'package:flutter_modular/flutter_modular.dart';
import 'package:prodsc/src/home/presentation/pages/home_page.dart';

class HomeModule extends Module {
  @override
  void routes(RouteManager r) {
    r.child('/', child: (context) => const HomePage());
  }
}
