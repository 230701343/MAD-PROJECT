import 'package:flutter/material.dart';
import '../../models/topic.dart';

class MaterialScreen extends StatelessWidget {
  final Topic topic;

  const MaterialScreen({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(topic.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Text(
            "Study Material for ${topic.title}\n\n"
            "This is where your detailed explanation will go.\n\n"
            "Later we will add:\n"
            "- Formulas\n"
            "- Examples\n"
            "- Tricks\n"
            "- Practice Questions Button",
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
