import 'package:flutter/material.dart';
import 'topic_list_screen.dart';
import 'dashboard_screen.dart';
import 'leaderboard_screen.dart';
import 'language_selection_screen.dart';
import '../services/user_service.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userName;

  const HomeScreen({
    super.key,
    required this.userName,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  String _userName = "User";

  @override
  void initState() {
    super.initState();
    _userName = widget.userName;
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final name = await UserService.getUserName();
    if (!mounted) return;
    setState(() {
      _userName = name;
    });
  }

  List<Widget> get _screens => [
        _HomeContent(userName: _userName),
        const DashboardScreen(),
        const LeaderboardScreen(),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SkillPath"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            tooltip: 'Select Language',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const LanguageSelectionScreen(),
                ),
              );
            },
          ),
        ],
      ),
      drawer: _buildDrawer(),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: const Color(0xFF6C4EFF),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(
              icon: Icon(Icons.leaderboard), label: 'Leaderboard'),
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6C4EFF), Color(0xFF9C8CFF)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Icon(Icons.school, color: Colors.white, size: 48),
                const SizedBox(height: 12),
                Text(
                  _userName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Your Learning Journey',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          _drawerItem(Icons.home, "Home", () {
            Navigator.pop(context);
            setState(() => _currentIndex = 0);
          }),
          _drawerItem(Icons.dashboard, "Dashboard", () {
            Navigator.pop(context);
            setState(() => _currentIndex = 1);
          }),
          _drawerItem(Icons.leaderboard, "Leaderboard", () {
            Navigator.pop(context);
            setState(() => _currentIndex = 2);
          }),
          const Divider(),
          _drawerItem(Icons.logout, "Logout", () async {
            await UserService.logout();
            if (!mounted) return;
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (route) => false,
            );
          }),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: onTap,
    );
  }
}

// ================= HOME CONTENT =================

class _HomeContent extends StatelessWidget {
  final String userName;

  const _HomeContent({required this.userName});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _welcomeCard(),
          const SizedBox(height: 24),
          const Text(
            "Coding",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _courseGrid([
            TrackCard(
              title: "Java",
              icon: Icons.code,
              color: Color(0xFF6C4EFF),
              description: "Master Java programming",
            ),
            TrackCard(
              title: "C++",
              icon: Icons.memory,
              color: Color(0xFF2ECC71),
              description: "Learn C++ fundamentals",
            ),
            TrackCard(
              title: "Python",
              icon: Icons.code_off,
              color: Color(0xFF3498DB),
              description: "Python + DSA",
            ),
          ]),
          const SizedBox(height: 24),
          const Text(
            "Technologies",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _courseGrid([
            TrackCard(
              title: "AWS",
              icon: Icons.cloud,
              color: Color(0xFFFF9900),
              description: "Cloud computing",
            ),
            TrackCard(
              title: "Flutter",
              icon: Icons.phone_android,
              color: Color(0xFF00B4AB),
              description: "Mobile development",
            ),
            TrackCard(
              title: "Fullstack",
              icon: Icons.web,
              color: Color(0xFF8E44AD),
              description: "Frontend + Backend",
            ),
            TrackCard(
              title: "AI",
              icon: Icons.smart_toy,
              color: Color(0xFFE67E22),
              description: "Artificial Intelligence",
            ),
          ]),
          const SizedBox(height: 24),
          const Text(
            "Career Skills",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _courseGrid([
            TrackCard(
              title: "Aptitude",
              icon: Icons.calculate,
              color: Color(0xFFF39C12),
              description: "Solve aptitude problems",
            ),
            TrackCard(
              title: "Communication",
              icon: Icons.record_voice_over,
              color: Color(0xFFE74C3C),
              description: "Improve communication",
            ),
            TrackCard(
              title: "SQL",
              icon: Icons.storage,
              color: Color(0xFF34495E),
              description: "Database queries",
            ),
          ]),
        ],
      ),
    );
  }

  Widget _welcomeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6C4EFF), Color(0xFF9C8CFF)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        "Welcome, $userName! 🎓",
        style: const TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _courseGrid(List<TrackCard> cards) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 0.85,
      children: cards,
    );
  }
}

// ================= TRACK CARD =================

class TrackCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final String description;

  const TrackCard({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => TopicListScreen(track: title)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
                color: Colors.black12, blurRadius: 10, offset: Offset(0, 6)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 36, color: color),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                description,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
