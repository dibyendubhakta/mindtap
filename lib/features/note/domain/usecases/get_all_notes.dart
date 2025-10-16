import 'package:note_taking_app_new/features/note/domain/entities/note.dart';

import '../repositories/note_repository.dart';

class GetAllNotesUseCase {
  final NoteRepository _repository;

  GetAllNotesUseCase(this._repository);

  List<Note> call() {
    return _repository.getAllNotes();
  }
}
