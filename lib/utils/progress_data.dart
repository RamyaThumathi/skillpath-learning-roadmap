class ProgressData {
  static final Map<String, List<String>> courseTopics = {
    "Java": [
      "Basics & Data Types",
      "Operators",
      "Control Statements",
      "Loops",
      "Arrays",
      "Strings",
      "Methods",
      "OOP Concepts",
      "Inheritance",
      "Spring Boot",
      "Interview Questions",
    ],
    "C++": [
      "Basics",
      "Operators",
      "Control Statements",
      "Functions",
      "OOP Concepts",
      "Pointers",
      "STL",
      "Files",
      "Templates",
      "Advanced",
      "Interview Questions",
    ],
    "Python": [
      "Basics",
      "Data Types",
      "Control Flow",
      "Functions",
      "OOP Concepts",
      "Modules",
      "Files",
      "Exception Handling",
      "Libraries",
      "Advanced",
      "Interview Questions",
    ],
    "AWS": [
      "Cloud Basics",
      "EC2",
      "S3",
      "VPC",
      "IAM",
      "RDS",
      "Lambda",
      "CloudWatch",
      "Security",
      "Architecture",
      "Interview Questions",
    ],
    "Flutter": [
      "Dart Basics",
      "Widgets",
      "Layouts",
      "Navigation",
      "State Management",
      "API Integration",
      "Local Storage",
      "Animations",
      "Testing",
      "Deployment",
      "Interview Questions",
    ],
    "SQL": [
      "DBMS Basics",
      "SQL Syntax",
      "SELECT Queries",
      "WHERE Clause",
      "JOINS",
      "GROUP BY",
      "Subqueries",
      "Indexes",
      "Transactions",
      "Normalization",
      "Interview Questions",
    ],
    "Aptitude": [
      "Percentages",
      "Profit & Loss",
      "Ratio & Proportion",
      "Time & Work",
      "Time & Speed",
      "Averages",
      "Mixtures",
      "Probability",
      "Pipes & Cisterns",
      "Data Interpretation",
      "Interview Questions",
    ],
    "Communication": [
      "Grammar",
      "Tenses",
      "Vocabulary",
      "Prepositions",
      "Articles",
      "Active & Passive",
      "Direct & Indirect",
      "Reading Comprehension",
      "Error Spotting",
      "Sentence Correction",
      "Interview Questions",
    ],
    "AI": [
      "AI Basics",
      "Machine Learning Intro",
      "Python for AI",
      "Supervised Learning",
      "Unsupervised Learning",
      "Neural Networks",
      "NLP",
      "Computer Vision",
      "Deep Learning",
      "Applications",
      "Interview Questions",
    ],
    "Fullstack": [
      "HTML",
      "CSS",
      "JavaScript",
      "DOM",
      "React",
      "Node.js",
      "Express",
      "APIs",
      "Database",
      "Deployment",
      "Interview Questions",
    ],
  };

  static final Map<String, List<bool>> progress = {
    for (var course in courseTopics.keys)
      course: List.generate(
        courseTopics[course]!.length,
        (i) => i == 0 || i == 10,
      ),
  };

  static bool isUnlocked(String course, int index) {
    return progress[course]?[index] ?? false;
  }

  static void unlockNext(String course, int index, double percent) {
    final topics = progress[course];
    if (topics == null) return;

    if (percent >= 50 && index + 1 < topics.length) {
      topics[index + 1] = true;
    }
  }

  static bool hasQuiz(int topicIndex) {
    return topicIndex <= 2 || topicIndex == 10;
  }
}
