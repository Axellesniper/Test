import 'package:learning/database/models/Question.dart';

class Level {
  final String title;
  final int levelNumber;
  final String exercise;
  final String explanation;
  final List<Question> questions;

  Level({
    required this.title,
    required this.levelNumber,
    required this.exercise,
    required this.explanation,
    required this.questions,
  });
}
