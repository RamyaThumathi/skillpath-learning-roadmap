import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'services/user_service.dart';
import 'services/language_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LanguageService.loadSavedLanguage();
  runApp(const SkillPathApp());
}

class SkillPathApp extends StatelessWidget {
  const SkillPathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LanguageService(),
      child: Consumer<LanguageService>(
        builder: (context, langService, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'SkillPath',
            locale: langService.currentLocale,
            supportedLocales: const [
              Locale('en'),
              Locale('hi'),
              Locale('te'),
              Locale('ta'),
              Locale('kn'),
              Locale('mr'),
              Locale('gu'),
              Locale('bn'),
            ],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            theme: ThemeData(
              primaryColor: const Color(0xFF6C4EFF),
              scaffoldBackgroundColor: const Color(0xFFF4F6FA),
              useMaterial3: true,

              // Optional: apply Poppins globally
              fontFamily: 'Poppins',
            ),
            home: const AppEntry(),
          );
        },
      ),
    );
  }
}

class AppEntry extends StatefulWidget {
  const AppEntry({super.key});

  @override
  State<AppEntry> createState() => _AppEntryState();
}

class _AppEntryState extends State<AppEntry> {
  bool _loading = true;
  bool _isLoggedIn = false;
  String _userName = 'User';

  @override
  void initState() {
    super.initState();
    _restoreSession();
  }

  Future<void> _restoreSession() async {
    final loggedIn = await UserService.isLoggedIn();

    if (loggedIn) {
      _userName = await UserService.getUserName();
    }

    if (!mounted) return;

    setState(() {
      _isLoggedIn = loggedIn;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.school, size: 80, color: Color(0xFF6C4EFF)),
              SizedBox(height: 16),
              CircularProgressIndicator(color: Color(0xFF6C4EFF)),
              SizedBox(height: 8),
              Text("Loading SkillPath..."),
            ],
          ),
        ),
      );
    }

    return _isLoggedIn ? HomeScreen(userName: _userName) : const LoginScreen();
  }
}
