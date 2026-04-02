import '../../models/question.dart';

class AwsQuestions {
  static final Map<int, List<Question>> data = {
    // ================= TOPIC 0 – CLOUD BASICS =================
    0: [
      Question(
        question: "AWS stands for?",
        options: [
          "Amazon Web Services",
          "Advanced Web System",
          "Amazon Wide Service",
          "Auto Web Solution"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "AWS is a?",
        options: ["Cloud platform", "OS", "Compiler", "Browser"],
        correctIndex: 0,
      ),
      Question(
        question: "EC2 is?",
        options: ["Virtual server", "Database", "Storage", "Networking"],
        correctIndex: 0,
      ),
      Question(
        question: "S3 is used for?",
        options: ["Object storage", "Compute", "Database", "Networking"],
        correctIndex: 0,
      ),
      Question(
        question: "IAM is used for?",
        options: [
          "User and permission management",
          "Storage",
          "Compute",
          "Networking"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "Which service is serverless compute?",
        options: ["Lambda", "EC2", "S3", "RDS"],
        correctIndex: 0,
      ),
      Question(
        question: "Which service is relational database?",
        options: ["RDS", "S3", "EC2", "VPC"],
        correctIndex: 0,
      ),
      Question(
        question: "Which service monitors resources?",
        options: ["CloudWatch", "IAM", "S3", "EC2"],
        correctIndex: 0,
      ),
      Question(
        question: "VPC stands for?",
        options: [
          "Virtual Private Cloud",
          "Virtual Public Cloud",
          "Very Private Cloud",
          "Virtual Protected Cloud"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "AWS pricing model is mainly?",
        options: [
          "Pay-as-you-go",
          "Fixed yearly",
          "Free forever",
          "One-time payment"
        ],
        correctIndex: 0,
      ),
    ],

    // ================= TOPIC 10 – INTERVIEW =================
    10: [
      Question(
        question: "What is EC2? (Infosys)",
        options: [
          "Virtual server",
          "Storage bucket",
          "Database",
          "Networking service"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is S3? (Accenture)",
        options: [
          "Object storage service",
          "Compute service",
          "Database",
          "Network tool"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is IAM used for? (TCS)",
        options: ["Access control", "Storage", "Compute", "Monitoring"],
        correctIndex: 0,
      ),
      Question(
        question: "What is AWS Lambda? (Wipro)",
        options: ["Serverless compute", "Database", "Storage", "Network"],
        correctIndex: 0,
      ),
      Question(
        question: "What is RDS? (Cognizant)",
        options: [
          "Relational database service",
          "Storage service",
          "Compute service",
          "Monitoring tool"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is VPC? (Capgemini)",
        options: [
          "Virtual network",
          "Storage bucket",
          "Database",
          "Compute instance"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is CloudWatch? (Infosys)",
        options: ["Monitoring service", "Database", "Compute", "Storage"],
        correctIndex: 0,
      ),
      Question(
        question: "Which service provides DNS? (TCS)",
        options: ["Route 53", "IAM", "S3", "EC2"],
        correctIndex: 0,
      ),
      Question(
        question: "What is Auto Scaling? (Accenture)",
        options: [
          "Automatic resource adjustment",
          "Storage service",
          "Database scaling",
          "Manual scaling"
        ],
        correctIndex: 0,
      ),
      Question(
        question: "What is Elastic Load Balancer? (Wipro)",
        options: [
          "Distributes traffic",
          "Stores files",
          "Runs code",
          "Monitors logs"
        ],
        correctIndex: 0,
      ),
    ],
  };
}
