import 'package:flutter/material.dart';
import '../subtopics/subtopic_screen.dart';

class BranchScreen extends StatelessWidget {
  const BranchScreen({super.key});

  final List<String> branches = const [
    "Quantitative Aptitude",
    "Logical Reasoning",
    "Data Interpretation",
    "Verbal Ability",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Aptitude Branches",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: branches.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              title: Text(
                branches[index],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SubtopicScreen(branch: branches[index]),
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
