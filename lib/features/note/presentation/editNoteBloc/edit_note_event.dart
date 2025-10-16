part of 'edit_note_bloc.dart';

@immutable
sealed class EditNoteEvent extends Equatable {}

final class LoadNote extends EditNoteEvent {
  final Note? note;

  LoadNote({required this.note});

  @override
  List<Object?> get props => [note];
}

final class NoteUpdated extends EditNoteEvent {
  final String title;
  final String content;

  NoteUpdated({required this.title, required this.content});

  @override
  List<Object?> get props => [title, content];
}

final class SaveNote extends EditNoteEvent {
  @override
  List<Object?> get props => [];
}

final class AutoSave extends EditNoteEvent {
  @override
  List<Object?> get props => [];
}
