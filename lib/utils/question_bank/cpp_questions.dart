import '../../models/question.dart';

class CppQuestions {
  static final Map<int, List<Question>> data = {
    // ================= BASICS =================
    0: [
      Question(
        question: "Which function is entry point?",
        options: ["start()", "main()", "run()", "init()"],
        correctIndex: 1,
      ),
      Question(
        question: "C++ uses which symbol to end statement?",
        options: [";", ":", ".", ","],
        correctIndex: 0,
      ),
      Question(
        question: "Header for input/output?",
        options: ["iostream", "stdio", "stream", "conio"],
        correctIndex: 0,
      ),
      Question(
        question: "Output statement?",
        options: ["cin", "cout", "print", "echo"],
        correctIndex: 1,
      ),
      Question(
        question: "Integer type?",
        options: ["int", "float", "char", "bool"],
        correctIndex: 0,
      ),
      Question(
        question: "Decimal type?",
        options: ["int", "float", "char", "bool"],
        correctIndex: 1,
      ),
      Question(
        question: "Character type?",
        options: ["char", "string", "text", "byte"],
        correctIndex: 0,
      ),
      Question(
        question: "Boolean values?",
        options: ["true/false", "yes/no", "1/2", "on/off"],
        correctIndex: 0,
      ),
      Question(
        question: "Which operator adds?",
        options: ["+", "-", "*", "/"],
        correctIndex: 0,
      ),
      Question(
        question: "Which operator compares equality?",
        options: ["=", "==", "!=", "<>"],
        correctIndex: 1,
      ),
    ],

    // ================= INTERVIEW =================
    10: [
      Question(
        question: "What is OOP? (Infosys)",
        options: [
          "Object-based programming",
          "Only functions",
          "Only variables",
          "None"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is a pointer? (TCS)",
        options: ["Variable storing address", "Function", "Loop", "Array"],
        correctIndex: 0,
      ),
      Question(
        question: "What is function overloading? (Wipro)",
        options: [
          "Same name, different parameters",
          "Same name same parameters",
          "Different functions",
          "No parameters"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is constructor? (Accenture)",
        options: [
          "Special function to initialize object",
          "Loop",
          "Variable",
          "Operator"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Which concept hides data? (Infosys)",
        options: [
          "Encapsulation",
          "Inheritance",
          "Polymorphism",
          "Abstraction"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is inheritance? (TCS)",
        options: [
          "Deriving class from another",
          "Creating variables",
          "Looping",
          "Memory allocation"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is polymorphism? (Capgemini)",
        options: ["Many forms of one function", "One form", "No form", "Loop"],
        correctIndex: 0,
      ),
      Question(
        question: "Which operator is used for dynamic memory? (Cognizant)",
        options: ["new", "malloc", "alloc", "create"],
        correctIndex: 0,
      ),
      Question(
        question: "Destructor is used for? (Infosys)",
        options: [
          "Releasing resources",
          "Creating object",
          "Looping",
          "Storing data"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is STL? (TCS)",
        options: [
          "Standard Template Library",
          "System Template Logic",
          "Storage Type Library",
          "None"
        ],
        correctIndex: 0,
      ),
    ],
  };
}
