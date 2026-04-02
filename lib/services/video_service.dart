import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/video_model.dart';

class VideoService {
  static const String _apiKey = "AIzaSyBsYHGlIUYWeVAWz9WEH24nPX1oEU6C6Qc";

  // ================= SEARCH QUERY BUILDER =================
  static String _buildSearchQuery(String course, int topicIndex) {
    final Map<String, List<String>> topicQueries = {
      "Java": [
        "Java basics data types",
        "Java operators",
        "Java control statements",
        "Java loops",
        "Java arrays",
        "Java strings",
        "Java methods",
        "Java OOP",
        "Java inheritance",
        "Spring Boot intro",
        "Java interview questions",
      ],
      "Python": [
        "Python basics",
        "Python data types",
        "Python control flow",
        "Python functions",
        "Python OOP",
        "Python modules",
        "Python file handling",
        "Python exceptions",
        "Python libraries",
        "Advanced Python",
        "Python interview questions",
      ],
      "C++": [
        "C++ basics",
        "C++ operators",
        "C++ control statements",
        "C++ functions",
        "C++ OOP",
        "C++ pointers",
        "C++ STL",
        "C++ file handling",
        "C++ templates",
        "Advanced C++",
        "C++ interview questions",
      ],
      "SQL": [
        "DBMS basics",
        "SQL syntax",
        "SQL select",
        "SQL where clause",
        "SQL joins",
        "SQL group by",
        "SQL subqueries",
        "SQL indexes",
        "SQL transactions",
        "SQL normalization",
        "SQL interview questions",
      ],
      "AWS": [
        "Cloud computing basics",
        "AWS EC2 tutorial",
        "AWS S3 tutorial",
        "AWS VPC",
        "AWS IAM",
        "AWS RDS",
        "AWS Lambda",
        "AWS CloudWatch",
        "AWS security",
        "AWS architecture",
        "AWS interview questions",
      ],
      "Flutter": [
        "Dart basics",
        "Flutter widgets",
        "Flutter layouts",
        "Flutter navigation",
        "Flutter state management",
        "Flutter API integration",
        "Flutter local storage",
        "Flutter animations",
        "Flutter testing",
        "Flutter deployment",
        "Flutter interview questions",
      ],
      "AI": [
        "AI basics",
        "Machine learning introduction",
        "Python for AI",
        "Supervised learning",
        "Unsupervised learning",
        "Neural networks",
        "NLP basics",
        "Computer vision",
        "Deep learning",
        "AI applications",
        "AI interview questions",
      ],
      "Aptitude": [
        "Percentages aptitude",
        "Profit and loss",
        "Ratio and proportion",
        "Time and work",
        "Speed and distance",
        "Averages",
        "Mixtures and alligation",
        "Probability",
        "Pipes and cisterns",
        "Data interpretation",
        "Aptitude interview questions",
      ],
      "Communication": [
        "English grammar basics",
        "English tenses",
        "English vocabulary",
        "Prepositions",
        "Articles in English",
        "Active and passive voice",
        "Direct and indirect speech",
        "Reading comprehension",
        "Error spotting",
        "Sentence correction",
        "HR interview questions",
      ],
      "Fullstack": [
        "HTML basics",
        "CSS basics",
        "JavaScript basics",
        "DOM manipulation",
        "React basics",
        "Node.js tutorial",
        "Express.js tutorial",
        "REST API tutorial",
        "Database basics",
        "Web deployment",
        "Full stack interview questions",
      ],
    };

    return topicQueries[course]?[topicIndex] ??
        "$course topic ${topicIndex + 1}";
  }

  // ================= FETCH VIDEOS =================
  static Future<List<VideoModel>> fetchVideosFromAPI(
      String courseName, int topicIndex) async {
    try {
      final query = _buildSearchQuery(courseName, topicIndex);

      final url = Uri.parse(
        "https://www.googleapis.com/youtube/v3/search"
        "?part=snippet"
        "&q=${Uri.encodeComponent(query)}"
        "&type=video"
        "&maxResults=5"
        "&order=relevance"
        "&key=$_apiKey",
      );

      final response = await http.get(url);
      if (response.statusCode != 200) return [];

      final data = jsonDecode(response.body);
      final List items = data['items'];

      return items.map<VideoModel>((item) {
        final snippet = item['snippet'];
        final videoId = item['id']['videoId'];

        return VideoModel(
          id: videoId,
          title: snippet['title'],
          description: snippet['description'],
          thumbnailUrl: snippet['thumbnails']['high']['url'],
          videoUrl: "https://www.youtube.com/watch?v=$videoId",
          channelName: snippet['channelTitle'],
          views: 0,
          rating: 4.5,
          publishTime: snippet['publishedAt'],
        );
      }).toList();
    } catch (e) {
      return [];
    }
  }

  // ================= DESCRIPTION =================
  static String getTopicDescription(String course, int topicIndex) {
    if (topicIndex == 10) {
      return """This section contains important interview theory questions for $course.
These questions are frequently asked in technical interviews.
They focus on core concepts and definitions.
You should be able to explain answers clearly.
Interviewers check your fundamentals first.
Most companies ask these questions.
Practice explaining answers verbally.
Use examples while answering.
Revise these before interviews.
Mastering these improves placement chances.""";
    }

    final Map<String, List<String>> descriptions = {
      "Java": [
        """Java basics cover variables, primitive data types, and syntax rules.
It explains how data is stored in memory.
You learn int, float, double, char, and boolean.
Variables store values during execution.
Java is strongly typed.
Types must be declared properly.
This topic builds programming foundation.
Most interview questions start here.
It improves coding confidence.
Essential for every Java developer.""",
        """Operators perform arithmetic and logical operations.
They are used in expressions.
Arithmetic operators include +, -, *, /.
Relational operators compare values.
Logical operators combine conditions.
Assignment operators store values.
Operators are used in all programs.
Important for conditions and loops.
Interviewers test operator behavior.
Mastering them improves logic.""",
      ],
    };

    return descriptions[course]?[topicIndex] ??
        """This topic is an important concept in $course.
It builds strong fundamentals.
Used in real-world applications.
Interviewers ask from this topic.
Practice examples for clarity.
It improves logic and coding.
Forms the base for advanced topics.
Important for placements.
Revise regularly.
Essential for mastering the course.""";
  }

  // ================= INTERVIEW THEORY QUESTIONS =================
  static List<String> getInterviewQuestions(String course) {
    return [
      "Explain the core concepts of $course.",
      "What are the main features of $course?",
      "Where is $course used in real-world applications?",
      "What are advantages of $course?",
      "Explain important components of $course.",
      "What are common interview questions in $course?",
      "What problems does $course solve?",
      "Explain architecture or structure of $course.",
      "What are best practices in $course?",
      "Explain a real-world example using $course."
    ];
  }
}
