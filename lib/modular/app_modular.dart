import 'package:flutter_modular/flutter_modular.dart';
import 'package:prodsc/core/network/client_service.dart';
import 'package:prodsc/modular/auth_module.dart';
import 'package:prodsc/modular/home_module.dart';

class AppModule extends Module {
  @override
  void binds(Injector i) {
    i.add(ClientService.new);
  }

  @override
  void routes(RouteManager r) {
    r.module('/', module: AuthModule());
    r.module('/home', module: HomeModule());
  }

  @override
  List<Module> get imports => [AuthModule(), HomeModule()];
}
