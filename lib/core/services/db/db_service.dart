import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../objectbox.g.dart';

class DbServices {
  static DbServices? _instance;
  late final Store _store;

  static DbServices get instance {
    if (_instance == null) {
      throw Error.safeToString("DB instance not created");
    }
    return _instance!;
  }

  Store get store => _store;

  /// Private constructor
  DbServices._(this._store);

  /// Create instance of dbService
  static Future<DbServices> create() async {
    // Safely create dbService instance
    if (_instance == null) {
      final docsDir = await getApplicationDocumentsDirectory();
      final store = await openStore(directory: p.join(docsDir.path, 'note_db'));
      _instance = DbServices._(store);
    }
    return _instance!;
  }

  void close() {
    _store.close();
  }

  /*  DbServices(this._objectBox) {
    _noteBox = _objectBox.store.box<NoteModel>();
  }

  int saveNote(NoteModel note) {
    debugPrint("Note saved id >>${note.id}");
    return _noteBox.put(
      NoteModel(
        title: note.title,
        content: note.content,
        createdAt: note.createdAt,
        updatedAt: note.updatedAt,
      ),
    );
  }

  List<NoteModel> getAllNotes() {
    return _noteBox.getAll();
  }*/
}
