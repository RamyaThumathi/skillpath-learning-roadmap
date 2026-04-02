import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/video_model.dart';
import '../services/video_service.dart';
import '../utils/progress_data.dart';
import 'quiz_screen.dart';

class TopicDetailScreen extends StatefulWidget {
  final String courseName;
  final int topicIndex;
  final String topicTitle;

  const TopicDetailScreen({
    super.key,
    required this.courseName,
    required this.topicIndex,
    required this.topicTitle,
  });

  @override
  State<TopicDetailScreen> createState() => _TopicDetailScreenState();
}

class _TopicDetailScreenState extends State<TopicDetailScreen> {
  late Future<List<VideoModel>> _videosFuture;
  bool showFullDescription = false;

  @override
  void initState() {
    super.initState();
    _videosFuture = VideoService.fetchVideosFromAPI(
      widget.courseName,
      widget.topicIndex,
    );
  }

  Future<void> _openVideo(String url) async {
    final Uri uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final isInterview = widget.topicIndex == 10;

    final description = VideoService.getTopicDescription(
      widget.courseName,
      widget.topicIndex,
    );

    final interviewQuestions =
        VideoService.getInterviewQuestions(widget.courseName);

    final shortText = description.split('\n').take(4).join('\n');

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.topicTitle),
        backgroundColor: const Color(0xFF6C4EFF),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================= DESCRIPTION OR INTERVIEW =================
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: isInterview
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: interviewQuestions
                            .map(
                              (q) => Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6),
                                child: Text("• $q",
                                    style: const TextStyle(fontSize: 15)),
                              ),
                            )
                            .toList(),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            showFullDescription ? description : shortText,
                            style: const TextStyle(fontSize: 15, height: 1.6),
                          ),
                          const SizedBox(height: 8),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                showFullDescription = !showFullDescription;
                              });
                            },
                            child: Text(
                              showFullDescription
                                  ? "Read Less ▲"
                                  : "Read More ▼",
                              style: const TextStyle(
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              "Recommended Videos",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            FutureBuilder<List<VideoModel>>(
              future: _videosFuture,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final videos = snapshot.data!;

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: videos.length,
                  itemBuilder: (context, index) {
                    final video = videos[index];

                    return GestureDetector(
                      onTap: () => _openVideo(video.videoUrl),
                      child: Card(
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          children: [
                            Image.network(
                              video.thumbnailUrl,
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    video.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    video.channelName,
                                    style: const TextStyle(
                                        color: Colors.grey, fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 24),

            // ================= QUIZ BUTTON =================
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.quiz),
                label: const Text("Start Quiz"),
                onPressed: () {
                  if (!ProgressData.hasQuiz(widget.topicIndex)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Quiz coming soon")),
                    );
                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => QuizScreen(
                        courseName: widget.courseName,
                        topicIndex: widget.topicIndex,
                        topicName: widget.topicTitle,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
