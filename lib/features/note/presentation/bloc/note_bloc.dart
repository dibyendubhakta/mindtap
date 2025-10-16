import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_taking_app_new/features/note/domain/usecases/get_all_notes.dart';
import 'package:note_taking_app_new/features/note/domain/usecases/save_note.dart';

import '../../domain/entities/note.dart';

part 'note_event.dart';
part 'note_state.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {
  SaveNoteUseCase saveNoteUseCase;
  GetAllNotesUseCase getAllNotesUseCase;

  NoteBloc({required this.getAllNotesUseCase, required this.saveNoteUseCase})
    : super(NoteInitial()) {
    on<GetNotes>(_getNotes);
  }

  FutureOr<void> _getNotes(GetNotes event, Emitter<NoteState> emit) {
    final List<Note> notes = getAllNotesUseCase();
    debugPrint("get notes in bloc length: ${notes.length}, notes: $notes");
    for (var elem in notes) {
      debugPrint(
        "get notes in bloc >> id ${elem.id}, title >> ${elem.title}, content >> ${elem.content}",
      );
    }
    emit(GetNotesSuccess(notes: notes));
  }
}
