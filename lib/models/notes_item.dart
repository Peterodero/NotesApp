import 'package:flutter/material.dart';
import 'package:notes_app/models/notes.dart';

class NotesItem extends StatelessWidget {
  const NotesItem( this.notes,{super.key});

  final Notes notes;

  @override
  Widget build(BuildContext context) {
    return Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(notes.title, style: Theme.of(context).textTheme.titleLarge,),
                    const Spacer(),
                    Text('Created on ${formatter.format(notes.date)}'),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Content'),
                        SizedBox(height: 10),
                        Text(notes.text),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
  }
  
}