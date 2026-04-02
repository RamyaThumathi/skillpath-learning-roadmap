import 'dart:math';
import '../../models/question.dart';

import 'java_questions.dart';
import 'cpp_questions.dart';
import 'python_questions.dart';
import 'aws_questions.dart';
import 'flutter_questions.dart';
import 'sql_questions.dart';
import 'aptitude_questions.dart';
import 'communication_questions.dart';
import 'ai_questions.dart';
import 'fullstack_questions.dart';

class QuestionBank {
  static final Map<String, Map<int, List<Question>>> data = {
    "Java": JavaQuestions.data,
    "C++": CppQuestions.data,
    "Python": PythonQuestions.data,
    "AWS": AwsQuestions.data,
    "Flutter": FlutterQuestions.data,
    "SQL": SqlQuestions.data,
    "Aptitude": AptitudeQuestions.data,
    "Communication": CommunicationQuestions.data,
    "AI": AiQuestions.data,
    "Fullstack": FullstackQuestions.data,
  };

  static List<Question> getQuestions(String course, int topicIndex) {
    final questions = data[course]?[topicIndex] ?? [];

    if (questions.isEmpty) return [];

    final shuffled = List<Question>.from(questions);
    shuffled.shuffle(Random());

    if (shuffled.length >= 10) {
      return shuffled.take(10).toList();
    }

    final result = <Question>[];
    while (result.length < 10) {
      result.addAll(shuffled);
    }
    result.shuffle(Random());
    return result.take(10).toList();
  }
}
