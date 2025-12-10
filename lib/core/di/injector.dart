import 'package:get_it/get_it.dart';
import 'package:mindtap/core/services/db/db_service.dart';
import 'package:mindtap/features/authentication/data/datasouraces/google_auth_datasource.dart';
import 'package:mindtap/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:mindtap/features/authentication/domain/repositories/auth_repository.dart';
import 'package:mindtap/features/authentication/domain/usecases/sign_in_with_google.dart';
import 'package:mindtap/features/authentication/presentation/authBloc/auth_bloc.dart';
import 'package:mindtap/features/note/domain/usecases/get_all_notes.dart';
import 'package:mindtap/features/note/presentation/bloc/note_bloc.dart';
import 'package:mindtap/features/note/presentation/editNoteBloc/edit_note_bloc.dart';

import '../../features/note/data/datasouraces/note_local_datasource.dart';
import '../../features/note/data/repositiries/note_repository_impl.dart';
import '../../features/note/domain/repositories/note_repository.dart';
import '../../features/note/domain/usecases/save_note.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Init Isar once
  final dbService = await DbServices.create();

  // DataSources
  sl.registerLazySingleton<NoteLocalDataSource>(
    () => NoteLocalDataSource(dbService),
  );

  // Repositories
  sl.registerLazySingleton<NoteRepository>(
    () => NoteRepositoryImpl(localDataSource: sl()),
  );

  // UseCases
  sl.registerLazySingleton<SaveNoteUseCase>(() => SaveNoteUseCase(sl()));
  sl.registerLazySingleton<GetAllNotesUseCase>(() => GetAllNotesUseCase(sl()));

  sl.registerFactory<NoteBloc>(
    () => NoteBloc(getAllNotesUseCase: sl(), saveNoteUseCase: sl()),
  );
  sl.registerFactory<EditNoteBloc>(() => EditNoteBloc(sl()));

  // DataSources
  sl.registerLazySingleton<GoogleAuthDataSources>(
    () => GoogleAuthDataSources(),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(googleAuthDataSources: sl()),
  );

  // Use case
  sl.registerLazySingleton<SignInWithGoogle>(
    () => SignInWithGoogle(authRepository: sl()),
  );

  // Bloc
  sl.registerLazySingleton<AuthBloc>(() => AuthBloc(signInWithGoogle: sl()));
}
