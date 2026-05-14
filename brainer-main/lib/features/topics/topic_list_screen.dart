import 'package:flutter/material.dart';
import '../../data/topic_data.dart';
import 'material_screen.dart';

class TopicListScreen extends StatelessWidget {
  const TopicListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topics = getTopics(); // 👈 IMPORTANT CHANGE

    return Scaffold(
      appBar: AppBar(title: const Text("Topics")),
      body: ListView.builder(
        itemCount: topics.length,
        itemBuilder: (context, index) {
          final topic = topics[index];

          return ListTile(
            title: Text(topic.title),
            subtitle: Text(topic.description),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MaterialScreen(topic: topic)),
              );
            },
          );
        },
      ),
    );
  }
}
