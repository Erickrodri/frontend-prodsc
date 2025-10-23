import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:prodsc/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:prodsc/src/auth/presentation/bloc/auth_state.dart';
import 'package:prodsc/src/auth/presentation/widgets/auth_background.dart';
import 'package:prodsc/src/auth/presentation/widgets/auth_form_widget.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Modular.get<AuthBloc>(),
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            Modular.to.navigate('/home/');
          } else if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Scaffold(
          body: AuthBackground(
            textTitle: 'Bienvenido',
            textSubtitle: 'Inicia sesión para continuar',
            child: const AuthFormWidget(),
          ),
        ),
      ),
    );
  }
}
