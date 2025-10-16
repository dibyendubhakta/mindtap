part of 'edit_note_bloc.dart';

@immutable
abstract class EditNoteState extends Equatable {}

final class EditNoteInitial extends EditNoteState {
  @override
  List<Object?> get props => [];
}

final class NoteLoadedState extends EditNoteState {
  final Note note;

  NoteLoadedState({required this.note});

  @override
  List<Object?> get props => [note];
}

final class NoteLoadingState extends EditNoteState {
  @override
  List<Object?> get props => [];
}

final class NoteSavingState extends EditNoteState {
  @override
  List<Object?> get props => [];
}

final class NoteSavedState extends EditNoteState {
  final Note note;

  NoteSavedState({required this.note});

  @override
  List<Object?> get props => [note];
}
