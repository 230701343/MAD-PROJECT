import 'package:flutter/material.dart';
import '../../models/topic.dart';

class PracticeScreen extends StatefulWidget {
  final Topic topic;

  const PracticeScreen({super.key, required this.topic});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  int currentIndex = 0;
  int score = 0;

  void checkAnswer(int selectedIndex) {
    if (selectedIndex == widget.topic.questions[currentIndex].correctIndex) {
      score++;
    }

    if (currentIndex < widget.topic.questions.length - 1) {
      setState(() {
        currentIndex++;
      });
    } else {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Quiz Completed"),
          content: Text("Your Score: $score"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text("Back"),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.topic.questions[currentIndex];

    return Scaffold(
      appBar: AppBar(title: Text(widget.topic.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(question.questionText, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            ...List.generate(
              question.options.length,
              (index) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: ElevatedButton(
                  onPressed: () => checkAnswer(index),
                  child: Text(question.options[index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
