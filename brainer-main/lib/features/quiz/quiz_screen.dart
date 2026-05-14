import 'dart:async';
import 'package:flutter/material.dart';
import '../../models/question.dart';
import '../result/result_screen.dart';
import '../../core/settings_service.dart';

class QuizScreen extends StatefulWidget {
  final List<Question> questions;

  const QuizScreen({super.key, required this.questions});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentIndex = 0;
  int score = 0;

  final int totalTime = 60;
  int remainingTime = 60;

  Timer? timer;

  int? selectedIndex;
  bool isAnswered = false;

  bool timerEnabled = true;

  @override
  void initState() {
    super.initState();
    loadTimerSetting();
  }

  Future<void> loadTimerSetting() async {
    timerEnabled = await SettingsService.getTimer();

    if (timerEnabled) {
      startTimer();
    }

    setState(() {});
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (remainingTime > 0) {
        setState(() {
          remainingTime--;
        });
      } else {
        t.cancel();
        finishQuiz();
      }
    });
  }

  void selectAnswer(int index) {
    if (isAnswered) return;

    setState(() {
      selectedIndex = index;
      isAnswered = true;

      if (index == widget.questions[currentIndex].correctIndex) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (currentIndex < widget.questions.length - 1) {
      setState(() {
        currentIndex++;
        selectedIndex = null;
        isAnswered = false;
      });
    } else {
      finishQuiz();
    }
  }

  void finishQuiz() {
    timer?.cancel();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ResultScreen(
          score: score,
          totalQuestions: widget.questions.length,
          timeTaken: timerEnabled ? totalTime - remainingTime : 0,
        ),
      ),
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  Color getOptionColor(int index) {
    if (!isAnswered) return Colors.white;

    if (index == widget.questions[currentIndex].correctIndex) {
      return Colors.green;
    }

    if (index == selectedIndex) {
      return Colors.red;
    }

    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.questions[currentIndex];

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          "Quiz",
          style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.blue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // 🔥 TIMER (only if enabled)
            if (timerEnabled)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "Time Left: $remainingTime sec",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),

            const SizedBox(height: 20),

            Text(
              "Question ${currentIndex + 1}/${widget.questions.length}",
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 10),

            Text(
              question.questionText,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 20),

            // 🟢 OPTIONS
            ...List.generate(
              question.options.length,
              (index) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Theme.of(
                        context,
                      ).textTheme.bodyLarge!.color,
                      backgroundColor: getOptionColor(index),
                      side: const BorderSide(color: Colors.deepPurple),
                      padding: const EdgeInsets.all(14),
                    ),
                    onPressed: () => selectAnswer(index),
                    child: Text(question.options[index]),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🔥 NEXT BUTTON
            if (isAnswered)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                  ),
                  onPressed: nextQuestion,
                  child: Text(
                    currentIndex < widget.questions.length - 1
                        ? "NEXT"
                        : "FINISH",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
