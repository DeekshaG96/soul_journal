import 'package:flutter/material.dart';

class JournalEntry {
  final String id;
  final String title;
  final String content;
  final DateTime date;
  final Color cardColor;

  JournalEntry({
    required this.id,
    required this.title,
    required this.content,
    required this.date,
    required this.cardColor,
  });
}
