part of 'note_bloc.dart';

@immutable
sealed class NoteState extends Equatable {}

final class NoteInitial extends NoteState {
  @override
  List<Object?> get props => [];
}

final class GetNotesLoading extends NoteState {
  @override
  List<Object?> get props => [];
}

final class GetNotesSuccess extends NoteState {
  final List<Note> notes;

  GetNotesSuccess({required this.notes});

  @override
  List<Object?> get props => [notes];
}
