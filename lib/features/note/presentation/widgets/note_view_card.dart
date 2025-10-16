import 'package:flutter/material.dart';

class NoteViewCard extends StatelessWidget {
  NoteViewCard({super.key, required this.title, required this.description});

  String title;
  String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.5),
            spreadRadius: 1,
            blurRadius: 8,
            offset: Offset(0, 1),
          ),
        ],
        border: Border.all(color: Colors.grey, width: 1.0),
      ),
      child: Column(children: [Text(title), Text(description)]),
    );
  }
}
