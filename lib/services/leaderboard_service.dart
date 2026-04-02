import '../services/progress_service.dart';
import '../services/user_service.dart';

class LeaderboardService {
  // Get leaderboard from local storage
  static Future<List<LeaderboardEntry>> getLeaderboard() async {
    final currentUserEmail = await UserService.getUserEmail();
    final users = await UserService.getAllUsers();

    final entries = <LeaderboardEntry>[];

    // Loop through registered users
    for (final entry in users.entries) {
      final email = entry.key;
      final data = entry.value as Map<String, dynamic>;
      final name = data['name'] as String? ?? email;

      // Get progress for this specific user
      final overallProgress =
          await ProgressService.getOverallProgress(userKey: email);

      final completedTopics =
          await ProgressService.getCompletedTopicsCount(userKey: email);

      final avgScore = await ProgressService.getAverageScore(userKey: email);

      entries.add(
        LeaderboardEntry(
          rank: 0,
          name: name,
          score: avgScore.round(),
          completedTopics: completedTopics,
          progress: overallProgress,
          isCurrentUser: email == currentUserEmail,
        ),
      );
    }

    // If no users exist → fallback to current user
    if (entries.isEmpty) {
      final currentUserName = await UserService.getUserName();

      final overallProgress = await ProgressService.getOverallProgress();
      final completedTopics = await ProgressService.getCompletedTopicsCount();
      final avgScore = await ProgressService.getAverageScore();

      entries.add(
        LeaderboardEntry(
          rank: 1,
          name: currentUserName,
          score: avgScore.round(),
          completedTopics: completedTopics,
          progress: overallProgress,
          isCurrentUser: true,
        ),
      );
    }

    // Sort by score DESC (highest first)
    entries.sort((a, b) => b.score.compareTo(a.score));

    // Assign ranks properly
    for (int i = 0; i < entries.length; i++) {
      entries[i].rank = i + 1;
    }

    return entries;
  }
}

class LeaderboardEntry {
  int rank;
  final String name;
  final int score;
  final int completedTopics;
  final double progress;
  final bool isCurrentUser;

  LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.score,
    required this.completedTopics,
    required this.progress,
    required this.isCurrentUser,
  });
}
