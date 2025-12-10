import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:mindtap/features/authentication/domain/usecases/sign_in_with_google.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  SignInWithGoogle signInWithGoogle;

  AuthBloc({required this.signInWithGoogle}) : super(AuthInitial()) {
    on<SignInWithGoogleEvent>(_signInWithGoogleEvent);
  }

  FutureOr<void> _signInWithGoogleEvent(
    SignInWithGoogleEvent event,
    Emitter<AuthState> emit,
  ) async {
    // GoogleSignIn googleSignIn;
    // googleSignIn = GoogleSignIn.instance;
    // await googleSignIn.initialize(
    //   clientId: "com.example.mindtap",
    //   serverClientId: "com.example.mindtap",
    // );
    // final authRes = await googleSignIn.authenticate();
    // print("Auth result >> $authRes");
    signInWithGoogle.call();
  }
}
