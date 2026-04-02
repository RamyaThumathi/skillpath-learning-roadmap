import 'package:flutter/material.dart';
import '../services/progress_service.dart';
import '../utils/progress_data.dart';
import '../services/user_service.dart';
import 'topic_list_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  double overallProgress = 0.0;
  int completedTopics = 0;
  double averageScore = 0.0;
  String userName = 'User';

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final email = await UserService.getUserEmail();
    final name = await UserService.getUserName();

    final progress = await ProgressService.getOverallProgress(userKey: email);
    final completed =
        await ProgressService.getCompletedTopicsCount(userKey: email);
    final avgScore = await ProgressService.getAverageScore(userKey: email);

    if (mounted) {
      setState(() {
        overallProgress = progress;
        completedTopics = completed;
        averageScore = avgScore;
        userName = name;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Dashboard"),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: _loadProgress,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting
              Text(
                "Hello $userName 👋",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Keep going, you are doing great!",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 24),

              // Overall Progress Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      "Overall Progress",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Circular Progress
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: overallProgress / 100),
                      duration: const Duration(seconds: 2),
                      builder: (context, value, _) {
                        return Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              height: 140,
                              width: 140,
                              child: CircularProgressIndicator(
                                value: value,
                                strokeWidth: 10,
                                backgroundColor: Colors.grey.shade200,
                                color: const Color(0xFF6C4EFF),
                              ),
                            ),
                            Text(
                              "${(value * 100).toStringAsFixed(1)}%",
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 16),

                    Text(
                      "$completedTopics topics completed",
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Stats
              Row(
                children: [
                  _statCard(
                    icon: Icons.check_circle,
                    title: "Completed",
                    value: "$completedTopics",
                    color: Colors.green,
                  ),
                  const SizedBox(width: 16),
                  _statCard(
                    icon: Icons.star,
                    title: "Avg Score",
                    value: "${averageScore.toStringAsFixed(1)}%",
                    color: Colors.orange,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Course Progress
              const Text(
                "Course Progress",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              ...ProgressData.courseTopics.keys.map(
                (course) => _CourseProgressCard(
                  courseName: course,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TopicListScreen(track: course),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

class _CourseProgressCard extends StatefulWidget {
  final String courseName;
  final VoidCallback onTap;

  const _CourseProgressCard({
    required this.courseName,
    required this.onTap,
  });

  @override
  State<_CourseProgressCard> createState() => _CourseProgressCardState();
}

class _CourseProgressCardState extends State<_CourseProgressCard> {
  int completedCount = 0;
  int totalCount = 0;

  @override
  void initState() {
    super.initState();
    _loadCourseProgress();
  }

  Future<void> _loadCourseProgress() async {
    final email = await UserService.getUserEmail();
    final topics = ProgressData.courseTopics[widget.courseName] ?? [];

    totalCount = topics.length;

    int completed = 0;
    for (int i = 0; i < topics.length; i++) {
      final score = await ProgressService.getTopicScore(
        widget.courseName,
        i,
        userKey: email,
      );

      if (score >= 50) {
        completed++;
      }
    }

    if (mounted) {
      setState(() {
        completedCount = completed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = totalCount > 0 ? completedCount / totalCount : 0.0;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.courseName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "$completedCount/$totalCount",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.grey.shade200,
                color: const Color(0xFF6C4EFF),
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
              ),
              const SizedBox(height: 8),
              Text(
                "${(progress * 100).toStringAsFixed(1)}% Complete",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
