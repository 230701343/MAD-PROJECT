import 'question.dart';

class Topic {
  final String branch;
  final String title;
  final String description;
  final String material;
  final List<Question> questions;

  Topic({
    required this.branch,
    required this.title,
    required this.description,
    required this.material,
    required this.questions,
  });
}
