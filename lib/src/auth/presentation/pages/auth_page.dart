import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:prodsc/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:prodsc/src/auth/presentation/bloc/auth_state.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Modular.get<AuthBloc>(),
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
            // TODO: Mostrar loading indicator
          } else if (state is AuthSuccess) {
            // TODO: Navegar a HomePage
            Modular.to.navigate('/home/');
          } else if (state is AuthError) {
            // TODO: Mostrar error message
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Auth'),
          ),
          body: const Center(
            child: Text('Auth Page'),
            // TODO: Agregar TextFormFields para username y password
            // TODO: Agregar botón para disparar LoginSubmitted event
          ),
        ),
      ),
    );
  }
}
