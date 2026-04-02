import 'package:flutter/material.dart';
import '../utils/progress_data.dart';
import '../services/progress_service.dart';
import '../services/user_service.dart';
import 'topic_detail_screen.dart';
import 'certificate_screen.dart';

class TopicListScreen extends StatefulWidget {
  final String track;

  const TopicListScreen({super.key, required this.track});

  @override
  State<TopicListScreen> createState() => _TopicListScreenState();
}

class _TopicListScreenState extends State<TopicListScreen> {
  String? userEmail;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    final email = await UserService.getUserEmail();
    setState(() {
      userEmail = email ?? "guest";
    });
  }

  @override
  Widget build(BuildContext context) {
    final topics = ProgressData.courseTopics[widget.track]!;

    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.track} Roadmap"),
        backgroundColor: const Color(0xFF6C4EFF),
      ),
      body: userEmail == null
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: topics.length,
                    itemBuilder: (context, index) {
                      return FutureBuilder<bool>(
                        future: ProgressService.isTopicUnlocked(
                          widget.track,
                          index,
                          userKey: userEmail,
                        ),
                        builder: (context, snapshot) {
                          final isUnlocked = snapshot.data ?? false;

                          return Card(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor:
                                    isUnlocked ? Colors.green : Colors.grey,
                                child: Icon(
                                  isUnlocked ? Icons.check : Icons.lock,
                                  color: Colors.white,
                                ),
                              ),
                              title: Text(
                                topics[index],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color:
                                      isUnlocked ? Colors.black : Colors.grey,
                                ),
                              ),
                              subtitle: Text(
                                isUnlocked
                                    ? "Unlocked — Start Learning"
                                    : "Locked — Complete previous topic (50%+)",
                              ),
                              onTap: isUnlocked
                                  ? () async {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => TopicDetailScreen(
                                            courseName: widget.track,
                                            topicIndex: index,
                                            topicTitle: topics[index],
                                          ),
                                        ),
                                      );
                                      setState(() {});
                                    }
                                  : null,
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),

                // Certificate button
                FutureBuilder<bool>(
                  future: ProgressService.isCourseCompleted(
                    widget.track,
                    userKey: userEmail,
                  ),
                  builder: (context, snapshot) {
                    final completed = snapshot.data ?? false;

                    if (!completed) return const SizedBox();

                    return Padding(
                      padding: const EdgeInsets.all(16),
                      child: ElevatedButton(
                        onPressed: () async {
                          final name = await UserService.getUserName();

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CertificateScreen(
                                userName: name,
                                courseName: widget.track,
                              ),
                            ),
                          );
                        },
                        child: const Text("View Certificate"),
                      ),
                    );
                  },
                ),
              ],
            ),
    );
  }
}
