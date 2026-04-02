import '../../models/question.dart';

class AiQuestions {
  static final Map<int, List<Question>> data = {
    // ================= TOPIC 0 – AI BASICS =================
    0: [
      Question(
        question: "AI stands for?",
        options: [
          "Automatic Intelligence",
          "Artificial Intelligence",
          "Advanced Interface",
          "Algorithmic Input"
        ],
        correctIndex: 1,
      ),
      Question(
        question: "AI systems learn from?",
        options: ["Data", "Water", "Music", "Paint"],
        correctIndex: 0,
      ),
      Question(
        question: "Machine Learning is a subset of?",
        options: ["AI", "Physics", "Biology", "Math"],
        correctIndex: 0,
      ),
      Question(
        question: "Which is an AI application?",
        options: ["Voice assistants", "Calculator", "Keyboard", "Monitor"],
        correctIndex: 0,
      ),
      Question(
        question: "AI is mainly used to?",
        options: [
          "Mimic human intelligence",
          "Store files",
          "Print documents",
          "Send emails"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Which company uses AI?",
        options: ["Google", "Microsoft", "Amazon", "All of the above"],
        correctIndex: 3,
      ),
      Question(
        question: "Which field is closely related to AI?",
        options: ["Machine Learning", "Painting", "Cooking", "Typing"],
        correctIndex: 0,
      ),
      Question(
        question: "AI is a branch of?",
        options: ["Computer Science", "Biology", "History", "Geography"],
        correctIndex: 0,
      ),
      Question(
        question: "AI helps in?",
        options: [
          "Medical diagnosis",
          "Self-driving cars",
          "Speech recognition",
          "All of the above"
        ],
        correctIndex: 3,
      ),
      Question(
        question: "Which is an AI-powered device?",
        options: ["Smart speaker", "Printer", "Scanner", "Keyboard"],
        correctIndex: 0,
      ),
    ],

    // ================= TOPIC 10 – INTERVIEW =================
    10: [
      Question(
        question: "What is Artificial Intelligence? (Infosys)",
        options: [
          "Machines performing human-like tasks",
          "Only programming",
          "Database system",
          "Operating system"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is Machine Learning? (TCS)",
        options: [
          "Subset of AI that learns from data",
          "Database",
          "Compiler",
          "Language"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Difference between AI and ML? (Wipro)",
        options: [
          "ML is subset of AI",
          "AI is subset of ML",
          "Both same",
          "None"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Which language is popular for AI? (Accenture)",
        options: ["Python", "HTML", "CSS", "XML"],
        correctIndex: 0,
      ),
      Question(
        question: "What is supervised learning? (Cognizant)",
        options: [
          "Learning with labeled data",
          "Learning without data",
          "Manual learning",
          "Random learning"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is unsupervised learning? (Capgemini)",
        options: [
          "Learning from unlabeled data",
          "Learning from labeled data",
          "Manual coding",
          "Database storage"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is deep learning? (Infosys)",
        options: [
          "Subset of ML using neural networks",
          "Database method",
          "Programming language",
          "Web framework"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Which is an ML algorithm? (TCS)",
        options: ["Linear Regression", "MS Word", "Excel", "Paint"],
        correctIndex: 0,
      ),
      Question(
        question: "Training data is used to? (Wipro)",
        options: [
          "Teach the model",
          "Delete files",
          "Play music",
          "Print text"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Model accuracy means? (Accenture)",
        options: [
          "Correct predictions",
          "Typing speed",
          "Internet speed",
          "File size"
        ],
        correctIndex: 0,
      ),
    ],
  };
}
