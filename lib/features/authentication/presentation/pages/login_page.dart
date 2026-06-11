import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mindtap/features/authentication/presentation/authBloc/auth_bloc.dart';

import '../../../../core/di/injector.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final bloc = sl<AuthBloc>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => bloc,
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            bloc.add(ListFilesEvent());
          },
          child: Icon(Icons.refresh),
        ),
        appBar: AppBar(title: Text("Login with google")),
        body: BlocConsumer<AuthBloc, AuthState>(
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

                  ElevatedButton(
                    onPressed: () {
                      bloc.add(ListFilesEvent());
                    },
                    child: Text("Get latest"),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      bloc.add(UploadFilesEvent());
                    },
                    child: Text("Upload"),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      bloc.add(RestoreFilesEvent());
                    },
                    child: Text("Restore"),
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
