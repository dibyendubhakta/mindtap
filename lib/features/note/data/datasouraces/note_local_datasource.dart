import 'package:mindtap/core/services/db/db_service.dart';
import 'package:mindtap/features/note/data/models/note_model.dart';
import 'package:objectbox/objectbox.dart';

class NoteLocalDataSource {
  final DbServices _dbServices;
  late final Box<NoteModel> _noteBox;

  NoteLocalDataSource(this._dbServices) {
    _noteBox = _dbServices.store.box<NoteModel>();
  }

  String getDbDirectory() {
    return _dbServices.store.directoryPath;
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
