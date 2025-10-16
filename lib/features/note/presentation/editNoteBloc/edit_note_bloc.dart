import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_taking_app_new/core/utils/debouncer.dart';

import '../../domain/entities/note.dart';
import '../../domain/usecases/save_note.dart';

part 'edit_note_event.dart';
part 'edit_note_state.dart';

class EditNoteBloc extends Bloc<EditNoteEvent, EditNoteState> {
  final SaveNoteUseCase saveNoteUseCase;
  Note? _currentNote;
  final Debouncer _debouncer = Debouncer(Duration(seconds: 2));
  bool _hasUnsavedChanges = false;

  EditNoteBloc(this.saveNoteUseCase) : super(EditNoteInitial()) {
    on<LoadNote>(_loadNote);
    on<NoteUpdated>(_noteUpdated);
    on<SaveNote>(_saveNote);
    on<AutoSave>(_autoSave);
  }

  FutureOr<void> _loadNote(LoadNote event, Emitter<EditNoteState> emit) {
    try {
      if (event.note == null) {
        _currentNote = Note(
          id: 0,
          title: "",
          content: "",
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
      } else {
        _currentNote = event.note;
      }
      emit(NoteLoadedState(note: _currentNote!));
    } catch (e) {
      debugPrint("Can't load note");
    }
  }

  FutureOr<void> _noteUpdated(NoteUpdated event, Emitter<EditNoteState> emit) {
    _currentNote = _currentNote!.copyWith(
      title: event.title,
      content: event.content,
    );
    _hasUnsavedChanges = true;
    add(AutoSave());
  }

  FutureOr<void> _saveNote(SaveNote event, Emitter<EditNoteState> emit) {
    debugPrint(
      "save note event called ************ title >> ${_currentNote!.title}",
    );
    if (_currentNote != null && _hasUnsavedChanges) {
      final savedNote = saveNoteUseCase.call(_currentNote!);
      _hasUnsavedChanges = false;
      _currentNote = savedNote;
    }
  }

  FutureOr<void> _autoSave(AutoSave event, Emitter<EditNoteState> emit) {
    _debouncer.call(() {
      add(SaveNote());
      debugPrint("note saved title >> ${_currentNote!.title}");
    });
  }

  // Method to save current changes synchronously before closing
  // Future<void> saveCurrentChanges() async {
  //   if (_hasUnsavedChanges && _currentNote != null) {
  //     debugPrint("Saving current changes before navigation...");
  //     _debouncer.dispose(); // Cancel any pending debounced saves
  //     final savedNote = saveNoteUseCase.call(_currentNote!);
  //     _hasUnsavedChanges = false;
  //     _currentNote = savedNote;
  //     debugPrint("Changes saved successfully: ${_currentNote!.title}");
  //   }
  // }

  @override
  Future<void> close() {
    debugPrint("edit note bloc closing ----------------------");
    _debouncer.dispose();
    return super.close();
  }
}
