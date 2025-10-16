import '../entities/note.dart';

abstract class NoteRepository {
  List<Note> getAllNotes();

  Note editNote(Note note);

  Note saveNote(Note note);
}
