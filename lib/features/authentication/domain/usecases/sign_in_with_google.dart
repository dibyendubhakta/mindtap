import 'package:mindtap/features/authentication/domain/repositories/auth_repository.dart';

class SignInWithGoogle {
  AuthRepository authRepository;

  SignInWithGoogle({required this.authRepository});

  Future<void> call() async {
    await authRepository.signIn();
  }
}
