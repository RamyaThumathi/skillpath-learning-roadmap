import 'package:flutter/material.dart';
import '../services/leaderboard_service.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  List<LeaderboardEntry> leaderboard = [];

  @override
  void initState() {
    super.initState();
    _loadLeaderboard();
  }

  Future<void> _loadLeaderboard() async {
    final entries = await LeaderboardService.getLeaderboard();
    if (mounted) {
      setState(() {
        leaderboard = entries;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Leaderboard")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: leaderboard.length,
        itemBuilder: (context, index) {
          final entry = leaderboard[index];

          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: entry.rank == 1
                    ? Colors.amber
                    : entry.rank == 2
                        ? Colors.grey
                        : entry.rank == 3
                            ? Colors.brown
                            : Colors.blueGrey,
                child: entry.rank <= 3
                    ? const Icon(Icons.emoji_events, color: Colors.white)
                    : Text(
                        "${entry.rank}",
                        style: const TextStyle(color: Colors.white),
                      ),
              ),
              title: Text(entry.name),
              subtitle: Text(
                  "${entry.completedTopics} topics • ${entry.progress.toInt()}% progress"),
              trailing: Text(
                "${entry.score}%",
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          );
        },
      ),
    );
  }
}
