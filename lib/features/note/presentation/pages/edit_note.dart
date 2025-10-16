import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_taking_app_new/features/note/presentation/editNoteBloc/edit_note_bloc.dart';

import '../../../../core/di/injector.dart';
import '../../domain/entities/note.dart';

class EditNote extends StatefulWidget {
  const EditNote({super.key, required this.note});

  final Note? note;

  @override
  State<EditNote> createState() => _EditNoteState();
}

class _EditNoteState extends State<EditNote> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  final bloc = sl<EditNoteBloc>();

  @override
  void dispose() {
    debugPrint("edit note dispose called -----------------------------------");
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: bloc..add(LoadNote(note: widget.note)),
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, result) async {
          if (didPop) return;

          // Save changes before navigation
          bloc.add(SaveNote());

          if (context.mounted) {
            Navigator.of(context).pop();
          }
        },
        child: Scaffold(
          appBar: AppBar(title: Text("Edit Note")),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: BlocBuilder<EditNoteBloc, EditNoteState>(
              builder: (context, state) {
                if (state is NoteLoadedState) {
                  _titleController.text = state.note.title ?? "";
                  _contentController.text = state.note.content;

                  return Column(
                    children: [
                      TextField(
                        controller: _titleController,
                        minLines: 1,
                        onChanged: (value) {
                          if (value.isEmpty) return;
                          context.read<EditNoteBloc>().add(
                            NoteUpdated(
                              title: value,
                              content: _contentController.text,
                            ),
                          );
                        },
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.black87,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(vertical: 0),
                          border: InputBorder.none,
                          hintText: "Title",
                          hintStyle: TextStyle(color: Colors.grey),
                        ),
                      ),
                      SizedBox(height: 5),
                      Expanded(
                        child: TextField(
                          controller: _contentController,
                          maxLines: null,
                          expands: true,
                          onChanged: (value) {
                            if (value.isEmpty) return;
                            context.read<EditNoteBloc>().add(
                              NoteUpdated(
                                title: _titleController.text,
                                content: value,
                              ),
                            );
                          },
                          decoration: InputDecoration(
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(vertical: 0),
                            border: InputBorder.none,
                            hintText: "Note",
                            hintStyle: TextStyle(color: Colors.grey),
                          ),
                        ),
                      ),
                    ],
                  );
                } else if (state is NoteLoadedState) {
                  return Center(child: CircularProgressIndicator());
                }
                return Text("Can't load note");
              },
            ),
          ),
        ),
      ),
    );
  }
}
