import 'package:mindtap/features/note/domain/entities/note.dart';
import 'package:mindtap/features/note/domain/repositories/note_repository.dart';

class EditNote {
  NoteRepository _noteRepository;

  EditNote(this._noteRepository);

  Note editNote(Note note) {
    return _noteRepository.editNote(note);
  }
}
