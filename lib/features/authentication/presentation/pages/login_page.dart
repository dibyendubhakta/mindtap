import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mindtap/features/authentication/presentation/authBloc/auth_bloc.dart';

import '../../../../core/di/injector.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final bloc = sl<AuthBloc>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login with google")),
      body: BlocProvider(
        create: (context) => bloc,
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {},
          builder: (context, state) {
            return Container(
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      bloc.add(SignInWithGoogleEvent());
                    },
                    child: Text("Login"),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
