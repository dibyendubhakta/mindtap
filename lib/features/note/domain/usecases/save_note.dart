import 'package:mindtap/features/note/domain/entities/note.dart';
import 'package:mindtap/features/note/domain/repositories/note_repository.dart';

class SaveNoteUseCase {
  final NoteRepository _repository;

  SaveNoteUseCase(this._repository);

  Note call(Note note) {
    return _repository.saveNote(note);
  }
}
