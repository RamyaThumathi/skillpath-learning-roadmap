import 'dart:async';
import 'package:flutter/material.dart';
import '../models/question.dart';
import '../utils/question_bank/question_bank.dart';
import '../services/progress_service.dart';
import '../services/user_service.dart';

class QuizScreen extends StatefulWidget {
  final String courseName;
  final int topicIndex;
  final String topicName;

  const QuizScreen({
    super.key,
    required this.courseName,
    required this.topicIndex,
    required this.topicName,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<Question> questions;

  int currentIndex = 0;
  int score = 0;
  int? selectedOption;
  bool answered = false;

  int timeLeft = 15; // 15 seconds per question
  Timer? timer;

  @override
  void initState() {
    super.initState();
    questions = QuestionBank.getQuestions(widget.courseName, widget.topicIndex);
    startTimer();
  }

  void startTimer() {
    timer?.cancel();
    timeLeft = 15;

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (timeLeft == 0) {
        t.cancel();
        nextOrSubmit();
      } else {
        setState(() {
          timeLeft--;
        });
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void checkAnswer(int option) {
    if (answered) return;

    setState(() {
      selectedOption = option;
      answered = true;

      if (option == questions[currentIndex].correctIndex) {
        score++;
      }
    });
  }

  void nextOrSubmit() {
    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
        selectedOption = null;
        answered = false;
      });
      startTimer();
    } else {
      showResult();
    }
  }

  // ================= RESULT + UNLOCK LOGIC =================
  void showResult() async {
    timer?.cancel();

    double percent = (score / questions.length) * 100;

    // Ensure userKey is never null
    final email = await UserService.getUserEmail() ?? "guest";

    // Save score and unlock next topic
    await ProgressService.saveTopicScore(
      widget.courseName,
      widget.topicIndex,
      percent,
      userKey: email,
    );

    if (!mounted) return;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Quiz Completed"),
        content: Text(
          "Score: $score / ${questions.length}\n"
          "Percentage: ${percent.toStringAsFixed(0)}%",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  Color _optionColor(int index, int correct) {
    if (!answered) return Colors.white;

    if (index == correct) {
      return Colors.green.shade200;
    } else if (index == selectedOption) {
      return Colors.red.shade200;
    }
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.topicName)),
        body: const Center(child: Text("Quiz coming soon")),
      );
    }

    final question = questions[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.topicName),
        backgroundColor: const Color(0xFF6C4EFF),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              "Time left: $timeLeft sec",
              style: const TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text("Question ${currentIndex + 1}/${questions.length}"),
            const SizedBox(height: 20),
            Text(
              question.question,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),

            // Options
            ...List.generate(question.options.length, (i) {
              return GestureDetector(
                onTap: () => checkAnswer(i),
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: _optionColor(i, question.correctIndex),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        selectedOption == i
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: Text(question.options[i])),
                    ],
                  ),
                ),
              );
            }),

            const Spacer(),

            // Next / Submit button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: answered ? nextOrSubmit : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C4EFF),
                  padding: const EdgeInsets.all(14),
                ),
                child: Text(
                  currentIndex == questions.length - 1 ? "Submit" : "Next",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
