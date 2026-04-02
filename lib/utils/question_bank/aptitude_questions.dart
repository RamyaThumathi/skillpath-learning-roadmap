import '../../models/question.dart';

class AptitudeQuestions {
  static final Map<int, List<Question>> data = {
    // ================= TOPIC 0 – PERCENTAGES =================
    0: [
      Question(
        question: "50% of 200?",
        options: ["50", "100", "150", "200"],
        correctIndex: 1,
      ),
      Question(
        question: "25% of 400?",
        options: ["50", "75", "100", "125"],
        correctIndex: 2,
      ),
      Question(
        question: "10% of 90?",
        options: ["9", "8", "7", "6"],
        correctIndex: 0,
      ),
      Question(
        question: "20% of 150?",
        options: ["20", "25", "30", "35"],
        correctIndex: 2,
      ),
      Question(
        question: "75% of 80?",
        options: ["60", "50", "70", "65"],
        correctIndex: 0,
      ),
      Question(
        question: "40% of 50?",
        options: ["10", "15", "20", "25"],
        correctIndex: 2,
      ),
      Question(
        question: "30% of 300?",
        options: ["60", "70", "80", "90"],
        correctIndex: 3,
      ),
      Question(
        question: "60% of 200?",
        options: ["100", "110", "120", "130"],
        correctIndex: 2,
      ),
      Question(
        question: "15% of 200?",
        options: ["20", "25", "30", "35"],
        correctIndex: 2,
      ),
      Question(
        question: "5% of 500?",
        options: ["10", "15", "20", "25"],
        correctIndex: 3,
      ),
    ],

    // ================= TOPIC 10 – INTERVIEW =================
    10: [
      Question(
        question: "Average of 10 and 20? (TCS)",
        options: ["10", "15", "20", "25"],
        correctIndex: 1,
      ),
      Question(
        question: "Speed = Distance / ? (Infosys)",
        options: ["Time", "Work", "Power", "Energy"],
        correctIndex: 0,
      ),
      Question(
        question: "If CP=100 and SP=120, profit?",
        options: ["10", "15", "20", "25"],
        correctIndex: 2,
      ),
      Question(
        question: "Time = Distance / ?",
        options: ["Speed", "Power", "Work", "Force"],
        correctIndex: 0,
      ),
      Question(
        question: "Simple interest formula?",
        options: ["(P×R×T)/100", "P+R+T", "P×R×T", "P/R/T"],
        correctIndex: 0,
      ),
      Question(
        question: "Average of 5, 10, 15?",
        options: ["10", "15", "20", "5"],
        correctIndex: 0,
      ),
      Question(
        question: "Profit occurs when?",
        options: ["SP > CP", "SP < CP", "SP = CP", "None"],
        correctIndex: 0,
      ),
      Question(
        question: "Loss occurs when?",
        options: ["SP < CP", "SP > CP", "SP = CP", "None"],
        correctIndex: 0,
      ),
      Question(
        question: "Average formula?",
        options: ["Sum / Count", "Sum × Count", "Count / Sum", "None"],
        correctIndex: 0,
      ),
      Question(
        question: "Distance = Speed × ?",
        options: ["Time", "Work", "Energy", "Power"],
        correctIndex: 0,
      ),
    ],
  };
}
