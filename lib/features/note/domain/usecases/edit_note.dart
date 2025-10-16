import 'package:note_taking_app_new/features/note/domain/entities/note.dart';
import 'package:note_taking_app_new/features/note/domain/repositories/note_repository.dart';

class EditNote {
  NoteRepository _noteRepository;

  EditNote(this._noteRepository);

  Note editNote(Note note) {
    return _noteRepository.editNote(note);
  }
}
