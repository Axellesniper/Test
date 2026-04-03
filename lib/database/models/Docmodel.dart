import 'package:learning/database/models/Question.dart';

class Docmodel {
  final String titre;
  final String developpement;
  final String exemple;
  final List<Question> questions;

  Docmodel({
    required this.titre,
    required this.developpement,
    required this.exemple,
    required this.questions,
  });
}
