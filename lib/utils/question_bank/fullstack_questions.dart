import '../../models/question.dart';

class FullstackQuestions {
  static final Map<int, List<Question>> data = {
    // ================= HTML BASICS =================
    0: [
      Question(
        question: "HTML is used for?",
        options: ["Structure", "Styling", "Logic", "Database"],
        correctIndex: 0,
      ),
      Question(
        question: "CSS is used for?",
        options: ["Structure", "Styling", "Logic", "Database"],
        correctIndex: 1,
      ),
      Question(
        question: "JavaScript is used for?",
        options: ["Structure", "Styling", "Logic", "Database"],
        correctIndex: 2,
      ),
      Question(
        question: "HTML stands for?",
        options: [
          "Hyper Text Markup Language",
          "High Text Machine Language",
          "Hyperlink Text Management",
          "Home Tool Markup Language"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Which tag creates a paragraph?",
        options: ["<p>", "<h1>", "<div>", "<span>"],
        correctIndex: 0,
      ),
      Question(
        question: "Which tag is used for images?",
        options: ["<img>", "<image>", "<src>", "<pic>"],
        correctIndex: 0,
      ),
      Question(
        question: "CSS property for text color?",
        options: ["font", "background", "color", "style"],
        correctIndex: 2,
      ),
      Question(
        question: "JavaScript runs in?",
        options: ["Browser", "Database", "Compiler", "Server only"],
        correctIndex: 0,
      ),
      Question(
        question: "Which is a frontend language?",
        options: ["HTML", "Java", "Python", "SQL"],
        correctIndex: 0,
      ),
      Question(
        question: "Which is used for page layout?",
        options: ["CSS", "HTML", "Java", "C++"],
        correctIndex: 0,
      ),
    ],

    // ================= INTERVIEW =================
    10: [
      Question(
        question: "What is full stack development? (Accenture)",
        options: [
          "Frontend + Backend",
          "Only frontend",
          "Only backend",
          "Database only"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is HTML used for? (Infosys)",
        options: ["Structure", "Styling", "Logic", "Database"],
        correctIndex: 0,
      ),
      Question(
        question: "What is CSS used for? (TCS)",
        options: ["Styling", "Logic", "Database", "Networking"],
        correctIndex: 0,
      ),
      Question(
        question: "What is JavaScript mainly used for? (Wipro)",
        options: ["Logic", "Styling", "Database", "Hosting"],
        correctIndex: 0,
      ),
      Question(
        question: "What is a REST API? (Cognizant)",
        options: [
          "Communication between systems",
          "Database",
          "UI tool",
          "Compiler"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is Node.js? (Infosys)",
        options: ["JavaScript runtime", "Database", "Framework", "Language"],
        correctIndex: 0,
      ),
      Question(
        question: "What is React? (TCS)",
        options: ["Frontend library", "Database", "Backend tool", "OS"],
        correctIndex: 0,
      ),
      Question(
        question: "What is a database? (Capgemini)",
        options: ["Data storage system", "UI tool", "Language", "Server"],
        correctIndex: 0,
      ),
      Question(
        question: "What is backend? (Accenture)",
        options: [
          "Server-side logic",
          "UI design",
          "CSS styling",
          "HTML layout"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Which part handles UI? (Infosys)",
        options: ["Frontend", "Backend", "Database", "Server"],
        correctIndex: 0,
      ),
    ],
  };
}
