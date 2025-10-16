import 'package:note_taking_app_new/features/note/data/models/note_model.dart';
import 'package:note_taking_app_new/features/note/domain/entities/note.dart';

extension NoteModelMapper on NoteModel {
  Note toDomain() {
    return Note(
      id: id,
      title: title,
      content: content,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension NoteDomainMapper on Note {
  NoteModel toModel() {
    return NoteModel(
      id: id,
      title: title,
      content: content,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
