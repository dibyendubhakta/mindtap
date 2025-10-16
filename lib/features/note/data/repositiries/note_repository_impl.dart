import 'package:note_taking_app_new/features/note/data/mapper/note_mapper.dart';
import 'package:note_taking_app_new/features/note/domain/entities/note.dart';

import '../../domain/repositories/note_repository.dart';
import '../datasouraces/note_local_datasource.dart';

class NoteRepositoryImpl extends NoteRepository {
  NoteLocalDataSource localDataSource;

  NoteRepositoryImpl({required this.localDataSource});

  @override
  List<Note> getAllNotes() {
    final notes = localDataSource.getAllNotes();
    return notes.map((item) => item.toDomain()).toList();
  }

  @override
  Note editNote(Note note) {
    final editedNote = localDataSource.editNote(note.toModel());
    return editedNote.toDomain();
  }

  @override
  Note saveNote(Note note) {
    final noteID = localDataSource.saveNote(note.toModel());
    final savedNote = localDataSource.getNoteById(noteID);
    return savedNote!.toDomain();
  }
}
