import 'package:get_it/get_it.dart';
import 'package:note_taking_app_new/core/services/db/db_service.dart';
import 'package:note_taking_app_new/features/note/domain/usecases/get_all_notes.dart';
import 'package:note_taking_app_new/features/note/presentation/bloc/note_bloc.dart';
import 'package:note_taking_app_new/features/note/presentation/editNoteBloc/edit_note_bloc.dart';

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
}
