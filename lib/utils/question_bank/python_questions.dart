import '../../models/question.dart';

class PythonQuestions {
  static final Map<int, List<Question>> data = {
    // ================= BASICS =================
    0: [
      Question(
        question: "Python is which type?",
        options: ["Compiled", "Interpreted", "Assembly", "Binary"],
        correctIndex: 1,
      ),
      Question(
        question: "File extension?",
        options: [".py", ".pt", ".python", ".pyt"],
        correctIndex: 0,
      ),
      Question(
        question: "Print function?",
        options: ["echo()", "print()", "show()", "write()"],
        correctIndex: 1,
      ),
      Question(
        question: "Comment symbol?",
        options: ["//", "#", "/*", "--"],
        correctIndex: 1,
      ),
      Question(
        question: "List uses?",
        options: ["[]", "{}", "()", "<>"],
        correctIndex: 0,
      ),
      Question(
        question: "Dictionary uses?",
        options: ["{}", "[]", "()", "<>"],
        correctIndex: 0,
      ),
      Question(
        question: "Tuple uses?",
        options: ["()", "{}", "[]", "<>"],
        correctIndex: 0,
      ),
      Question(
        question: "Boolean values?",
        options: ["True/False", "Yes/No", "1/2", "On/Off"],
        correctIndex: 0,
      ),
      Question(
        question: "Which defines function?",
        options: ["def", "func", "function", "define"],
        correctIndex: 0,
      ),
      Question(
        question: "Which loop exists?",
        options: ["for", "repeat", "loop", "each"],
        correctIndex: 0,
      ),
    ],

    // ================= INTERVIEW =================
    10: [
      Question(
        question: "Python is used for? (Infosys)",
        options: ["Web, AI, automation", "Only games", "Only OS", "None"],
        correctIndex: 0,
      ),
      Question(
        question: "What is a list? (TCS)",
        options: ["Ordered collection", "Function", "Loop", "Class"],
        correctIndex: 0,
      ),
      Question(
        question: "What is a dictionary? (Wipro)",
        options: ["Key-value pairs", "Loop", "Class", "Function"],
        correctIndex: 0,
      ),
      Question(
        question: "What is indentation in Python? (Infosys)",
        options: [
          "Defines code blocks",
          "Adds comments",
          "Imports modules",
          "None"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is a function? (TCS)",
        options: ["Reusable code block", "Variable", "Loop", "Class"],
        correctIndex: 0,
      ),
      Question(
        question: "Which keyword defines class? (Accenture)",
        options: ["class", "def", "object", "new"],
        correctIndex: 0,
      ),
      Question(
        question: "What is pip? (Cognizant)",
        options: ["Package manager", "Compiler", "Database", "Editor"],
        correctIndex: 0,
      ),
      Question(
        question: "What is a module? (Infosys)",
        options: ["Python file", "Loop", "Database", "Variable"],
        correctIndex: 0,
      ),
      Question(
        question: "Which type is immutable? (TCS)",
        options: ["Tuple", "List", "Dictionary", "Set"],
        correctIndex: 0,
      ),
      Question(
        question: "Which keyword handles exceptions? (Wipro)",
        options: ["try", "loop", "case", "catch"],
        correctIndex: 0,
      ),
    ],
  };
}
