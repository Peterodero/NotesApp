import 'package:flutter/material.dart';
import 'package:notes_app/models/notes.dart';

class NewNotesScreen extends StatefulWidget {
  const NewNotesScreen({required this.onSaveNotes, super.key});

  final void Function(Notes notes) onSaveNotes;

  @override
  State<StatefulWidget> createState() {
    return _NewNotesScreenState();
  }
}

class _NewNotesScreenState extends State<NewNotesScreen> {
  DateTime? _selectedDate;

  final _titleController = TextEditingController();
  final _textController = TextEditingController();

  void _selectDate() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 1, now.month, now.day);
    final lastDate = DateTime(now.year + 1, now.month, now.day);
    final pickedDate = await showDatePicker(
      context: context,
      firstDate: firstDate,
      initialDate: now,
      lastDate: lastDate,
    );

    setState(() {
      _selectedDate = pickedDate;
    });
  }

  void _saveNotes() {
    if (_textController.text.trim().isEmpty ||
        _titleController.text.trim().isEmpty ||
        _selectedDate == null) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Invalid Input'),
          content: const Text(
            'Please makes sure a valid data input was entered...',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Okay'),
            ),
          ],
        ),
      );
      return;
    }

    widget.onSaveNotes(
      Notes(
        title: _titleController.text,
        date: _selectedDate!,
        text: _textController.text,
      ),
    );
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: TextField(
                    controller: _titleController,
                    decoration: InputDecoration(label: const Text('Title')),
                  ),
                ),
                Spacer(),
                Text(
                  _selectedDate == null
                      ? 'No selected date'
                      : formatter.format(_selectedDate!),
                ),
                IconButton(
                  onPressed: _selectDate,
                  icon: Icon(Icons.calendar_month),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: InputDecoration(label: const Text('Add notes')),
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Cancel'),
                ),

                ElevatedButton(
                  onPressed: _saveNotes,
                  child: const Text('Save'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
