import 'package:flutter/material.dart';
import 'package:notes_app/models/notes.dart';
import 'package:notes_app/models/notes_item.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({required this.onRemoveNotes,required this.notes, super.key});

  final List<Notes> notes;
  final void Function(Notes notes) onRemoveNotes;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: notes.length,
      itemBuilder: (context, index) => Dismissible(
        key: ValueKey(notes[index]),
        background: Container(
          color: Theme.of(context).colorScheme.error,
          margin: EdgeInsets.symmetric(
            horizontal: Theme.of(context).cardTheme.margin!.horizontal,
          ),
        ),
        onDismissed: (direction) => {
          onRemoveNotes(notes[index])
        },
        child: NotesItem(notes[index]),
      ),
    );
  }
}
