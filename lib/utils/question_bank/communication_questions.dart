import '../../models/question.dart';

class CommunicationQuestions {
  static final Map<int, List<Question>> data = {
    // ================= GRAMMAR =================
    0: [
      Question(
        question: "Choose the correct sentence.",
        options: [
          "She go to school daily.",
          "She goes to school daily.",
          "She going to school daily.",
          "She gone to school daily."
        ],
        correctIndex: 1,
      ),
      Question(
        question: "Plural of 'child'?",
        options: ["Childs", "Children", "Childes", "Childrens"],
        correctIndex: 1,
      ),
      Question(
        question: "Opposite of 'hot'?",
        options: ["Warm", "Cold", "Cool", "Heat"],
        correctIndex: 1,
      ),
      Question(
        question: "Correct article: ___ apple",
        options: ["a", "an", "the", "no article"],
        correctIndex: 1,
      ),
      Question(
        question: "Synonym of 'happy'?",
        options: ["Sad", "Joyful", "Angry", "Tired"],
        correctIndex: 1,
      ),
      Question(
        question: "Correct tense: She ___ eating.",
        options: ["is", "are", "am", "be"],
        correctIndex: 0,
      ),
      Question(
        question: "Antonym of 'fast'?",
        options: ["Quick", "Rapid", "Slow", "Swift"],
        correctIndex: 2,
      ),
      Question(
        question: "Which is a noun?",
        options: ["Run", "Beautiful", "Table", "Quickly"],
        correctIndex: 2,
      ),
      Question(
        question: "Correct spelling?",
        options: ["Recieve", "Receive", "Receeve", "Receve"],
        correctIndex: 1,
      ),
      Question(
        question: "Which is a verb?",
        options: ["Jump", "Table", "Blue", "Happy"],
        correctIndex: 0,
      ),
    ],

    // ================= TENSES =================
    1: [
      Question(
        question: "Past tense of 'go'?",
        options: ["Gone", "Went", "Goed", "Going"],
        correctIndex: 1,
      ),
      Question(
        question: "Future tense uses?",
        options: ["was", "is", "will", "had"],
        correctIndex: 2,
      ),
      Question(
        question: "Present continuous example?",
        options: ["She eats", "She ate", "She is eating", "She will eat"],
        correctIndex: 2,
      ),
      Question(
        question: "Past of 'write'?",
        options: ["Wrote", "Written", "Write", "Writing"],
        correctIndex: 0,
      ),
      Question(
        question: "Correct: They ___ playing.",
        options: ["is", "are", "am", "be"],
        correctIndex: 1,
      ),
      Question(
        question: "Future of 'eat'?",
        options: ["ate", "eaten", "will eat", "eats"],
        correctIndex: 2,
      ),
      Question(
        question: "Past tense of 'run'?",
        options: ["Run", "Runned", "Ran", "Running"],
        correctIndex: 2,
      ),
      Question(
        question: "Present tense of 'went'?",
        options: ["Go", "Gone", "Going", "Goes"],
        correctIndex: 0,
      ),
      Question(
        question: "Past tense of 'see'?",
        options: ["Seen", "Saw", "See", "Seeing"],
        correctIndex: 1,
      ),
      Question(
        question: "Correct: I ___ a letter yesterday.",
        options: ["write", "wrote", "written", "writing"],
        correctIndex: 1,
      ),
    ],

    // ================= INTERVIEW =================
    10: [
      Question(
        question: "Tell me about yourself. (TCS)",
        options: [
          "Introduce education and skills",
          "Talk about movies",
          "Say nothing",
          "Only say name"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Why should we hire you? (Infosys)",
        options: [
          "I am skilled and motivated",
          "Because I need job",
          "No reason",
          "Others told"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What are your strengths? (Accenture)",
        options: [
          "Explain relevant skills",
          "Say nothing",
          "Talk about hobbies only",
          "Avoid question"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "How do you handle pressure? (Wipro)",
        options: [
          "Stay calm and prioritize tasks",
          "Ignore work",
          "Blame others",
          "Quit"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is your weakness? (Cognizant)",
        options: [
          "Mention real weakness with improvement",
          "Say none",
          "Blame others",
          "Refuse answer"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Where do you see yourself in 5 years?",
        options: [
          "Growing with the company",
          "No idea",
          "In another field",
          "Not working"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Are you willing to relocate?",
        options: ["Yes", "No", "Maybe", "Not sure"],
        correctIndex: 0,
      ),
      Question(
        question: "Why did you choose this field?",
        options: [
          "Interest and career growth",
          "Friends told",
          "No reason",
          "Random choice"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What motivates you?",
        options: ["Learning and growth", "Money only", "Pressure", "Nothing"],
        correctIndex: 0,
      ),
      Question(
        question: "How do you work in a team?",
        options: [
          "Collaborate and communicate",
          "Work alone only",
          "Avoid team",
          "Ignore others"
        ],
        correctIndex: 0,
      ),
    ],
  };
}
