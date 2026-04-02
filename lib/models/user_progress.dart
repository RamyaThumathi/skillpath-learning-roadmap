class UserProgress {
  final String courseName;
  final int topicIndex;
  final double score;
  final DateTime completedAt;
  final bool isUnlocked;

  UserProgress({
    required this.courseName,
    required this.topicIndex,
    required this.score,
    required this.completedAt,
    required this.isUnlocked,
  });

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    return UserProgress(
      courseName: json['courseName'] ?? '',
      topicIndex: json['topicIndex'] ?? 0,
      score: (json['score'] ?? 0.0).toDouble(),
      completedAt: DateTime.parse(json['completedAt'] ?? DateTime.now().toIso8601String()),
      isUnlocked: json['isUnlocked'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'courseName': courseName,
      'topicIndex': topicIndex,
      'score': score,
      'completedAt': completedAt.toIso8601String(),
      'isUnlocked': isUnlocked,
    };
  }
}





