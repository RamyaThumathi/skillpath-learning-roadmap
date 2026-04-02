import 'package:shared_preferences/shared_preferences.dart';
import '../utils/progress_data.dart';

class ProgressService {
  // Build user specific key
  static String _buildKey(String? userKey, String key) {
    if (userKey == null) return key;
    return "${userKey}_$key";
  }

  // ================= SAVE SCORE + UNLOCK =================
  static Future<void> saveTopicScore(String course, int index, double score,
      {String? userKey}) async {
    final prefs = await SharedPreferences.getInstance();

    // Save score
    final scoreKey = _buildKey(userKey, "${course}_${index}_score");
    await prefs.setDouble(scoreKey, score);

    // Unlock next topic permanently if score >= 50
    if (score >= 50) {
      final nextUnlockKey = _buildKey(userKey, "${course}_${index + 1}_unlock");
      await prefs.setBool(nextUnlockKey, true);
    }
  }

  // ================= GET SCORE =================
  static Future<double> getTopicScore(String course, int index,
      {String? userKey}) async {
    final prefs = await SharedPreferences.getInstance();
    final key = _buildKey(userKey, "${course}_${index}_score");

    final value = prefs.get(key);

    if (value is double) return value;
    if (value is int) return value.toDouble();

    return 0.0;
  }

  // ================= CHECK UNLOCK =================
  static Future<bool> isTopicUnlocked(String course, int index,
      {String? userKey}) async {
    final topics = ProgressData.courseTopics[course];
    if (topics == null) return false;

    // Topic 0 always unlocked
    if (index == 0) return true;

    // Interview topic always unlocked (last topic)
    if (index == topics.length - 1) return true;

    final prefs = await SharedPreferences.getInstance();
    final key = _buildKey(userKey, "${course}_${index}_unlock");

    return prefs.getBool(key) ?? false;
  }

  // ================= COURSE COMPLETED =================
  static Future<bool> isCourseCompleted(String course,
      {String? userKey}) async {
    final topics = ProgressData.courseTopics[course];
    if (topics == null) return false;

    // Exclude interview topic (last one)
    for (int i = 0; i < topics.length - 1; i++) {
      final score = await getTopicScore(course, i, userKey: userKey);
      if (score < 50) return false;
    }

    return true;
  }

  // ================= COMPLETED COUNT =================
  static Future<int> getCompletedTopicsCount({String? userKey}) async {
    int completed = 0;

    for (var course in ProgressData.courseTopics.keys) {
      final topics = ProgressData.courseTopics[course]!;

      for (int i = 0; i < topics.length; i++) {
        final score = await getTopicScore(course, i, userKey: userKey);
        if (score >= 50) completed++;
      }
    }
    return completed;
  }

  // ================= OVERALL PROGRESS =================
  static Future<double> getOverallProgress({String? userKey}) async {
    int totalTopics = 0;
    int completedTopics = 0;

    for (var course in ProgressData.courseTopics.keys) {
      final topics = ProgressData.courseTopics[course]!;
      totalTopics += topics.length;

      for (int i = 0; i < topics.length; i++) {
        final score = await getTopicScore(course, i, userKey: userKey);
        if (score >= 50) completedTopics++;
      }
    }

    if (totalTopics == 0) return 0.0;
    return (completedTopics / totalTopics) * 100;
  }

  // ================= AVERAGE SCORE =================
  static Future<double> getAverageScore({String? userKey}) async {
    double total = 0;
    int count = 0;

    for (var course in ProgressData.courseTopics.keys) {
      final topics = ProgressData.courseTopics[course]!;

      for (int i = 0; i < topics.length; i++) {
        final score = await getTopicScore(course, i, userKey: userKey);
        if (score > 0) {
          total += score;
          count++;
        }
      }
    }

    if (count == 0) return 0.0;
    return total / count;
  }
}
