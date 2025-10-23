import 'package:flutter_modular/flutter_modular.dart';
import 'package:prodsc/core/network/client_service.dart';
import 'package:prodsc/src/auth/data/datasources/auth_datasource_remote.dart';
import 'package:prodsc/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:prodsc/src/auth/presentation/pages/auth_page.dart';

class AuthModule extends Module {
  @override
  void binds(Injector i) {
    i.add<AuthDataSourceRemote>(
      () => AuthDataSourceRemote(i.get<ClientService>()),
    );
    i.add<AuthBloc>(
      () => AuthBloc(i.get<AuthDataSourceRemote>()),
    );
  }

  @override
  void routes(RouteManager r) {
    r.child('/', child: (context) => const AuthPage());
  }
}
