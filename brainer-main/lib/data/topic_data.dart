import '../models/topic.dart';
import '../models/question.dart';

List<Topic> getTopics() {
  return [
    Topic(
      branch: "Quantitative Aptitude",
      title: "Time & Work",
      description: "Learn how to solve work & time problems",
      material: """
TIME & WORK

If A can complete a work in 10 days,
One day work of A = 1/10

If B completes in 20 days,
One day work of B = 1/20

Together:
1/10 + 1/20 = 3/20

Total time = 20/3 days
""",
      questions: [
        Question(
          questionText:
              "If A completes work in 10 days, what is A's one day work?",
          options: ["1/10", "10", "1/5", "5"],
          correctIndex: 0,
        ),
        Question(
          questionText:
              "If A and B complete work in 10 and 20 days respectively, their combined one day work?",
          options: ["3/20", "1/30", "1/15", "2/15"],
          correctIndex: 0,
        ),
        Question(
          questionText:
              "If combined work rate is 3/20 per day, total time required?",
          options: ["20/3 days", "3/20 days", "10 days", "15 days"],
          correctIndex: 0,
        ),
      ],
    ),

    Topic(
      branch: "Quantitative Aptitude",
      title: "Profit & Loss",
      description: "Business mathematics basics",
      material: """
PROFIT & LOSS

Profit = SP - CP
Loss = CP - SP

Profit % = (Profit / CP) × 100
Loss % = (Loss / CP) × 100
""",
      questions: [
        Question(
          questionText: "If CP = 100 and SP = 120, what is the profit?",
          options: ["20", "10", "120", "100"],
          correctIndex: 0,
        ),
        Question(
          questionText: "If CP = 200 and SP = 150, what is the loss?",
          options: ["50", "25", "100", "150"],
          correctIndex: 0,
        ),
        Question(
          questionText: "Profit % when CP=100 and SP=120?",
          options: ["20%", "10%", "5%", "25%"],
          correctIndex: 0,
        ),
      ],
    ),
  ];
}
