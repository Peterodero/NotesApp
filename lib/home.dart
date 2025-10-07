import 'package:flutter/material.dart';
import 'package:notes_app/list_screen.dart';
import 'package:notes_app/models/notes.dart';
import 'package:notes_app/new_notes_screen.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() {
    return _HomeState();
  }
}

class _HomeState extends State<Home> {
  final List<Notes> _addedNotes = [
    Notes(title: 'Test', date: DateTime.now(), text: 'This is a test'),
    Notes(title: 'Test2', date: DateTime.now(), text: 'This is a test2'),
  ];

  void _saveNotes(Notes notes) {
    setState(() {
      _addedNotes.add(notes);
    });
  }

  void _addNotes() {
    showModalBottomSheet(
      useSafeArea: true,
      isScrollControlled: true,
      context: context,
      builder: (context) => NewNotesScreen(onSaveNotes: _saveNotes),
    );
  }

  void _removeNotes(Notes notes) {
    final notesIndex = _addedNotes.indexOf(notes);
    setState(() {
      _addedNotes.remove(notes);
    });

    ScaffoldMessenger.of(context).clearSnackBars();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 4),
        content: const Text('Notes deleted'),
        action: SnackBarAction(label: 'Undo', onPressed: () {
          setState(() {
            _addedNotes.insert(notesIndex, notes);
          });
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget mainContent = const Center(
      child: Text('No notes found.Start adding some!'),
    );

    if (_addedNotes.isNotEmpty) {
      mainContent = ListScreen(notes: _addedNotes, onRemoveNotes: _removeNotes);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notes App'),
        // actionsIconTheme: IconThemeData(color: Colors.white),
        actions: [
          IconButton(onPressed: _addNotes, icon: Icon(Icons.add)),
          IconButton(onPressed: () {}, icon: Icon(Icons.search_rounded)),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color.fromARGB(255, 184, 182, 182), Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(child: mainContent),
      ),
    );
  }
}
