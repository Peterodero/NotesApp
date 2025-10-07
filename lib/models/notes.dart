import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

final formatter = DateFormat.yMd();

class Notes {
  Notes({required this.title, required this.date, required this.text})
    : id = uuid.v4();

  final String id;
  final String title;
  final DateTime date;
  final String text;

  String get formattedDate {
    return formatter.format(date);
  }

}
