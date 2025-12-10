import 'package:mindtap/features/authentication/data/datasouraces/google_auth_datasource.dart';
import 'package:mindtap/features/authentication/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  GoogleAuthDataSources googleAuthDataSources;

  AuthRepositoryImpl({required this.googleAuthDataSources});

  @override
  Future<void> signIn() async {
    await googleAuthDataSources.signIn();
  }
}
