import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import 'package:mindtap/features/note/presentation/bloc/note_bloc.dart';

import '../../../../core/config/route_constant.dart';
import '../../../../core/di/injector.dart';
import '../../domain/entities/note.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final bloc = sl<NoteBloc>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (ctx) => bloc..add(GetNotes()),
      child: Scaffold(
        floatingActionButton: BlocBuilder<NoteBloc, NoteState>(
          builder: (context, state) {
            return FloatingActionButton(
              onPressed: () async {
                await context.pushNamed(RouteConstant.editNotePathName);
                debugPrint("returned from edit note ==========");
                if (!context.mounted) return;
                context.read<NoteBloc>().add(GetNotes());
              },
              child: const Icon(Icons.add),
            );
          },
        ),
        appBar: AppBar(
          title: Text("Home"),
          actionsPadding: const EdgeInsets.symmetric(horizontal: 15),
          actions: [
            CircleAvatar(
              child: InkWell(
                onTap: () {
                  context.pushNamed(RouteConstant.loginPathName);
                },
                child: Icon(Icons.g_mobiledata),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: BlocBuilder<NoteBloc, NoteState>(
              builder: (context, state) {
                if (state is GetNotesSuccess) {
                  if (state.notes.isEmpty) {
                    return Center(
                      child: Text(
                        "No note available tap the + button to add a new",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18),
                      ),
                    );
                  }
                  debugPrint(
                    "get note success in UI length: ${state.notes.length}",
                  );
                  for (var elem in state.notes) {
                    debugPrint(
                      "get notes in UI >> id ${elem.id}, title >> ${elem.title}, content >> ${elem.content}",
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Expanded(child: PietPainting()),
                      Expanded(
                        child: MasonryGridView.count(
                          crossAxisCount: 2,
                          // 2 columns → like Google Keep
                          mainAxisSpacing: 3,
                          crossAxisSpacing: 3,
                          itemCount: state.notes.length,
                          itemBuilder: (context, index) {
                            return NoteCard(note: state.notes[index]);
                          },
                        ),
                      ),
                    ],
                  );
                } else if (state is GetNotesLoading) {
                  return Center(child: CircularProgressIndicator());
                }
                return Container(color: Colors.blue, child: Text("Initial"));
              },
            ),
          ),
        ),
      ),
    );
  }
}

class NoteCard extends StatelessWidget {
  final Note note;

  const NoteCard({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await context.pushNamed(RouteConstant.editNotePathName, extra: note);
        if (!context.mounted) return;
        // Use the same bloc instance from context, not a new one from service locator
        context.read<NoteBloc>().add(GetNotes());
      },
      child: Card(
        color: Colors.yellow[100],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                note.title!,
                style: const TextStyle(
                  fontSize: 18,
                  height: 1.3,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                note.content,
                maxLines: 10,
                overflow: TextOverflow.ellipsis,
                selectionColor: Colors.greenAccent,
                style: const TextStyle(fontSize: 15, height: 1.3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
