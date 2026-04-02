import '../../models/question.dart';

class FlutterQuestions {
  static final Map<int, List<Question>> data = {
    // ================= DART BASICS =================
    0: [
      Question(
        question: "Flutter uses which language?",
        options: ["Java", "Kotlin", "Dart", "Swift"],
        correctIndex: 2,
      ),
      Question(
        question: "Flutter is mainly used for?",
        options: ["Web only", "Mobile apps", "OS", "Games only"],
        correctIndex: 1,
      ),
      Question(
        question: "UI elements in Flutter are called?",
        options: ["Widgets", "Classes", "Functions", "Files"],
        correctIndex: 0,
      ),
      Question(
        question: "Which company developed Flutter?",
        options: ["Apple", "Microsoft", "Google", "Meta"],
        correctIndex: 2,
      ),
      Question(
        question: "Flutter apps are written in?",
        options: ["C++", "Java", "Dart", "Python"],
        correctIndex: 2,
      ),
      Question(
        question: "Which widget is used for layout?",
        options: ["Text", "Row", "Icon", "Image"],
        correctIndex: 1,
      ),
      Question(
        question: "Which widget displays text?",
        options: ["Text", "Container", "Column", "AppBar"],
        correctIndex: 0,
      ),
      Question(
        question: "Which widget arranges items vertically?",
        options: ["Row", "Stack", "Column", "List"],
        correctIndex: 2,
      ),
      Question(
        question: "Which file contains main() function?",
        options: ["home.dart", "app.dart", "main.dart", "index.dart"],
        correctIndex: 2,
      ),
      Question(
        question: "Hot reload is used for?",
        options: [
          "Restart phone",
          "Quick UI updates",
          "Delete app",
          "Compile OS"
        ],
        correctIndex: 1,
      ),
    ],

    // ================= INTERVIEW =================
    10: [
      Question(
        question: "What is a widget in Flutter? (Infosys)",
        options: ["UI element", "Database", "Compiler", "API"],
        correctIndex: 0,
      ),
      Question(
        question: "What is StatefulWidget? (TCS)",
        options: [
          "Widget with mutable state",
          "Static widget",
          "Database widget",
          "API widget"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is StatelessWidget? (Wipro)",
        options: [
          "Widget without state",
          "Widget with state",
          "Database widget",
          "Controller"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is hot reload? (Accenture)",
        options: [
          "Update UI instantly",
          "Restart device",
          "Delete cache",
          "Compile OS"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Which language is used in Flutter? (Infosys)",
        options: ["Java", "Dart", "Python", "Swift"],
        correctIndex: 1,
      ),
      Question(
        question: "What is BuildContext? (TCS)",
        options: ["Widget location in tree", "Database", "Compiler", "API"],
        correctIndex: 0,
      ),
      Question(
        question: "Which widget is root of app? (Cognizant)",
        options: ["MaterialApp", "Text", "Row", "Icon"],
        correctIndex: 0,
      ),
      Question(
        question: "What is pubspec.yaml? (Infosys)",
        options: ["Dependency file", "Database", "UI layout", "Image file"],
        correctIndex: 0,
      ),
      Question(
        question: "What is setState() used for? (Capgemini)",
        options: [
          "Update UI",
          "Delete widget",
          "Restart app",
          "Create database"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Which widget creates app bar? (TCS)",
        options: ["AppBar", "Row", "Text", "Icon"],
        correctIndex: 0,
      ),
    ],
  };
}
