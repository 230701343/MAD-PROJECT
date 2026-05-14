import 'package:flutter/material.dart';
import '../../models/topic.dart';
import '../../data/topic_data.dart';
import '../materials/material_screen.dart';

class SubtopicScreen extends StatelessWidget {
  final String branch;

  const SubtopicScreen({super.key, required this.branch});

  // 🔥 Subtopics mapped by branch
  List<String> getSubtopics() {
    switch (branch) {
      case "Quantitative Aptitude":
        return [
          "Profit & Loss",
          "Work and Time",
          "Time & Distance",
          "Percentages",
          "Ratio & Proportion",
          "Simple & Compound Interest",
          "Permutation & Combination",
          "Probability",
          "Averages",
          "Mixtures & Allegations",
        ];

      case "Logical Reasoning":
        return [
          "Blood Relations",
          "Coding & Decoding",
          "Direction Sense",
          "Seating Arrangement",
          "Syllogism",
          "Statement & Conclusion",
          "Puzzles",
        ];

      case "Data Interpretation":
        return ["Bar Graph", "Pie Chart", "Line Graph", "Tables", "Caselet DI"];

      case "Verbal Ability":
        return [
          "Synonyms",
          "Antonyms",
          "Reading Comprehension",
          "Error Spotting",
          "Sentence Correction",
          "Para Jumbles",
        ];

      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final subtopics = getSubtopics();

    // 🔥 Get all topics from data file
    final List<Topic> allTopics = getTopics();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FF),
      appBar: AppBar(
        title: Text(
          branch,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: subtopics.length,
        itemBuilder: (context, index) {
          final subtopicTitle = subtopics[index];

          // 🔥 Find matching topic safely
          final Topic topic = allTopics.firstWhere(
            (t) =>
                t.title.toLowerCase() == subtopicTitle.toLowerCase() &&
                t.branch == branch,
            orElse: () => Topic(
              branch: branch,
              title: subtopicTitle,
              description: "Coming Soon",
              material: "Content will be added soon.",
              questions: [],
            ),
          );

          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 3,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
              title: Text(
                subtopicTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: const Text("Tap to study material"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MaterialScreen(topic: topic),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
