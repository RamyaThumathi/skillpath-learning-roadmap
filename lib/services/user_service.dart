import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class UserService {
  static const String _userNameKey = 'user_name';
  static const String _userIdKey = 'user_id';
  static const String _userEmailKey = 'user_email';
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _usersDataKey = 'users_data';

  // ================= REGISTER =================
  static Future<bool> registerUser({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final usersJson = prefs.getString(_usersDataKey) ?? '{}';
    final Map<String, dynamic> users = jsonDecode(usersJson);

    final emailKey = email.toLowerCase();

    // Gmail-only validation
    final gmailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@gmail\.com$');
    if (!gmailRegex.hasMatch(emailKey)) {
      return false;
    }

    // Email already exists
    if (users.containsKey(emailKey)) {
      return false;
    }

    // Phone already exists
    for (final user in users.values) {
      if (user['phone'] == phone) {
        return false;
      }
    }

    // Stable User ID
    final userId = "user_${emailKey.hashCode}";

    // Save user
    users[emailKey] = {
      'name': name,
      'email': emailKey,
      'password': password, // In real apps, hash this
      'phone': phone,
      'userId': userId,
      'createdAt': DateTime.now().toIso8601String(),
    };

    await prefs.setString(_usersDataKey, jsonEncode(users));

    // Auto login after registration
    await _saveSession(
      name: name,
      email: emailKey,
      userId: userId,
    );

    return true;
  }

  // ================= LOGIN =================
  static Future<Map<String, dynamic>?> loginUser({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final usersJson = prefs.getString(_usersDataKey);
    if (usersJson == null) {
      return {'error': 'No users found. Please register.'};
    }

    final Map<String, dynamic> users = jsonDecode(usersJson);
    final emailKey = email.toLowerCase();

    if (!users.containsKey(emailKey)) {
      return {'error': 'User not found'};
    }

    final userData = users[emailKey];

    if (userData['password'] != password) {
      return {'error': 'Invalid password'};
    }

    await _saveSession(
      name: userData['name'],
      email: emailKey,
      userId: userData['userId'],
    );

    return {
      'success': true,
      'name': userData['name'],
      'email': emailKey,
      'userId': userData['userId'],
    };
  }

  // ================= UPDATE PASSWORD =================
  static Future<bool> updatePassword({
    required String email,
    required String newPassword,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(_usersDataKey);

    if (usersJson == null) return false;

    final Map<String, dynamic> users = jsonDecode(usersJson);
    final emailKey = email.toLowerCase();

    if (!users.containsKey(emailKey)) return false;

    users[emailKey]['password'] = newPassword;

    await prefs.setString(_usersDataKey, jsonEncode(users));
    return true;
  }

  // ================= SESSION =================
  static Future<void> _saveSession({
    required String name,
    required String email,
    required String userId,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_userNameKey, name);
    await prefs.setString(_userEmailKey, email);
    await prefs.setString(_userIdKey, userId);
    await prefs.setBool(_isLoggedInKey, true);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  static Future<String> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userNameKey) ?? 'User';
  }

  static Future<String?> getUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userEmailKey);
  }

  static Future<String> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userIdKey) ?? 'guest_user';
  }

  static Future<void> updateUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    final email = await getUserEmail();

    await prefs.setString(_userNameKey, name);

    if (email != null) {
      final usersJson = prefs.getString(_usersDataKey) ?? '{}';
      final Map<String, dynamic> users = jsonDecode(usersJson);

      if (users.containsKey(email)) {
        users[email]['name'] = name;
        await prefs.setString(_usersDataKey, jsonEncode(users));
      }
    }
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, false);
  }

  // ================= USERS =================
  static Future<Map<String, dynamic>> getAllUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(_usersDataKey);
    if (usersJson == null) return {};
    return jsonDecode(usersJson) as Map<String, dynamic>;
  }

  static Future<String> initializeUser() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool(_isLoggedInKey) ?? false;

    if (isLoggedIn) {
      return prefs.getString(_userNameKey) ?? 'User';
    }

    return 'User';
  }
}
