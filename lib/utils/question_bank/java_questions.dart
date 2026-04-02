import '../../models/question.dart';

class JavaQuestions {
  static final Map<int, List<Question>> data = {
    // ================= TOPIC 0 – BASICS =================
    0: [
      Question(
        question: "Which is a primitive data type in Java?",
        options: ["String", "int", "Object", "ArrayList"],
        correctIndex: 1,
      ),
      Question(
        question: "Size of int in Java?",
        options: ["2 bytes", "4 bytes", "8 bytes", "Depends"],
        correctIndex: 1,
      ),
      Question(
        question: "Default value of boolean?",
        options: ["true", "false", "0", "null"],
        correctIndex: 1,
      ),
      Question(
        question: "Which type stores characters?",
        options: ["char", "String", "int", "bool"],
        correctIndex: 0,
      ),
      Question(
        question: "Which is not primitive?",
        options: ["int", "float", "String", "char"],
        correctIndex: 2,
      ),
      Question(
        question: "Which type stores decimal values?",
        options: ["int", "float", "char", "boolean"],
        correctIndex: 1,
      ),
      Question(
        question: "Range of byte in Java?",
        options: ["-128 to 127", "0 to 255", "-256 to 255", "0 to 127"],
        correctIndex: 0,
      ),
      Question(
        question: "Which keyword declares an integer variable?",
        options: ["var", "int", "let", "num"],
        correctIndex: 1,
      ),
      Question(
        question: "Which type has highest precision?",
        options: ["float", "double", "int", "long"],
        correctIndex: 1,
      ),
      Question(
        question: "Which is a 64-bit integer?",
        options: ["int", "long", "short", "byte"],
        correctIndex: 1,
      ),
    ],

    // ================= TOPIC 1 – OPERATORS =================
    1: [
      Question(
        question: "Which operator is used for addition?",
        options: ["+", "-", "*", "/"],
        correctIndex: 0,
      ),
      Question(
        question: "Equality operator in Java?",
        options: ["=", "==", "!=", "<>"],
        correctIndex: 1,
      ),
      Question(
        question: "Logical AND operator?",
        options: ["&&", "||", "&", "!"],
        correctIndex: 0,
      ),
      Question(
        question: "Increment operator?",
        options: ["++", "--", "+=", "*="],
        correctIndex: 0,
      ),
      Question(
        question: "Modulus operator?",
        options: ["/", "%", "*", "+"],
        correctIndex: 1,
      ),
      Question(
        question: "Assignment operator?",
        options: ["=", "==", "!=", "<="],
        correctIndex: 0,
      ),
      Question(
        question: "Logical OR operator?",
        options: ["||", "&&", "|", "&"],
        correctIndex: 0,
      ),
      Question(
        question: "Inequality operator?",
        options: ["!=", "==", "<=", "="],
        correctIndex: 0,
      ),
      Question(
        question: "Division operator?",
        options: ["/", "%", "*", "-"],
        correctIndex: 0,
      ),
      Question(
        question: "5 > 3 result?",
        options: ["true", "false", "5", "3"],
        correctIndex: 0,
      ),
    ],

    // ================= TOPIC 2 – CONTROL STATEMENTS =================
    2: [
      Question(
        question: "Decision-making statement?",
        options: ["if", "for", "while", "loop"],
        correctIndex: 0,
      ),
      Question(
        question: "Multiple condition keyword?",
        options: ["if", "switch", "loop", "case"],
        correctIndex: 1,
      ),
      Question(
        question: "Default block in switch?",
        options: ["else", "default", "case", "break"],
        correctIndex: 1,
      ),
      Question(
        question: "Keyword to exit switch?",
        options: ["stop", "exit", "break", "return"],
        correctIndex: 2,
      ),
      Question(
        question: "Nested if means?",
        options: [
          "if inside if",
          "loop inside if",
          "none",
          "switch inside loop"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Switch works with?",
        options: ["int", "char", "String", "All"],
        correctIndex: 3,
      ),
      Question(
        question: "Else block runs when?",
        options: ["true", "false", "null", "zero"],
        correctIndex: 1,
      ),
      Question(
        question: "Which is valid if?",
        options: ["if(x>5)", "if x>5", "if{x>5}", "if:x>5"],
        correctIndex: 0,
      ),
      Question(
        question: "Which checks another condition?",
        options: ["else if", "switch", "loop", "case"],
        correctIndex: 0,
      ),
      Question(
        question: "Which statement executes repeatedly?",
        options: ["loop", "if", "switch", "case"],
        correctIndex: 0,
      ),
    ],

    // ================= TOPIC 10 – INTERVIEW =================
    10: [
      Question(
        question: "What is Encapsulation? (Asked in Infosys)",
        options: [
          "Hiding data inside class",
          "Multiple inheritance",
          "Method overloading",
          "Memory allocation"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is JVM? (TCS)",
        options: [
          "Java Virtual Machine",
          "Java Variable Method",
          "Java Verified Mode",
          "Joint Virtual Machine"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is method overloading? (Wipro)",
        options: [
          "Same method name, different parameters",
          "Same name same parameters",
          "Different method names",
          "No parameters"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Which keyword is used for inheritance? (Accenture)",
        options: ["extends", "implements", "this", "super"],
        correctIndex: 0,
      ),
      Question(
        question: "What is polymorphism? (Cognizant)",
        options: ["Many forms", "Single class", "Only variables", "No methods"],
        correctIndex: 0,
      ),
      Question(
        question: "What is abstraction? (Capgemini)",
        options: [
          "Hiding implementation",
          "Multiple objects",
          "Only variables",
          "None"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Which is not OOP concept? (Infosys)",
        options: [
          "Encapsulation",
          "Inheritance",
          "Compilation",
          "Polymorphism"
        ],
        correctIndex: 2,
      ),
      Question(
        question: "Which access modifier is most restrictive? (TCS)",
        options: ["private", "public", "protected", "default"],
        correctIndex: 0,
      ),
      Question(
        question: "What is constructor? (Wipro)",
        options: [
          "Special method to initialize object",
          "Loop",
          "Operator",
          "Variable"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Which keyword refers to current object? (Accenture)",
        options: ["this", "super", "self", "current"],
        correctIndex: 0,
      ),
    ],
  };
}
