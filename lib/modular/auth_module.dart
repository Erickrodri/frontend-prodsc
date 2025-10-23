import 'package:flutter_modular/flutter_modular.dart';
import 'package:prodsc/core/network/client_service.dart';
import 'package:prodsc/modular/app_modular.dart';
import 'package:prodsc/src/auth/data/datasources/auth_datasource_remote.dart';
import 'package:prodsc/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:prodsc/src/auth/presentation/pages/auth_page.dart';

class AuthModule extends Module {
  @override
  void binds(Injector i) {
    i.add(AuthDataSourceRemote.new);
    i.add(AuthBloc.new);
  }

  @override
  void routes(RouteManager r) {
    r.child('/', child: (context) => const AuthPage());
  }

  @override
  List<Module> get imports => [AppModule()];
}
