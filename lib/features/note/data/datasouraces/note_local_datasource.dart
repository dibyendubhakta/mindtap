import 'package:note_taking_app_new/core/services/db/db_service.dart';
import 'package:note_taking_app_new/features/note/data/models/note_model.dart';
import 'package:objectbox/objectbox.dart';

class NoteLocalDataSource {
  final DbServices _dbServices;
  late final Box<NoteModel> _noteBox;

  NoteLocalDataSource(this._dbServices) {
    _noteBox = _dbServices.store.box<NoteModel>();
  }

  /// Get all saved notes
  List<NoteModel> getAllNotes() {
    return _noteBox.getAll();
  }

  NoteModel? getNoteById(int id) {
    return _noteBox.get(id);
  }

  /// Save note to db
  int saveNote(NoteModel note) {
    return _noteBox.put(note);
  }

  NoteModel editNote(NoteModel note) {
    final id = _noteBox.put(note);
    return _noteBox.get(id)!;
  }
}
