import '../../domain/entities/note.dart';
import '../models/note_model.dart';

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
