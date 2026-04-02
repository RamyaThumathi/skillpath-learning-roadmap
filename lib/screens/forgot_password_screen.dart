import 'package:flutter/material.dart';
import 'dart:math';
import '../services/user_service.dart';
import 'reset_password_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String? generatedOtp;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _sendOtp() async {
    if (!_formKey.currentState!.validate()) return;

    final email = _emailController.text.trim().toLowerCase();
    final users = await UserService.getAllUsers();

    if (!mounted) return;

    if (!users.containsKey(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("User not found")),
      );
      return;
    }

    // Generate 6-digit OTP
    final random = Random();
    generatedOtp = (100000 + random.nextInt(900000)).toString();

    // Show OTP (simulation)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("OTP: $generatedOtp")),
    );

    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResetPasswordScreen(
          email: email,
          otp: generatedOtp!,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Forgot Password"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Gmail Field
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Gmail";
                  }

                  final gmailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@gmail\.com$');

                  if (!gmailRegex.hasMatch(value.trim())) {
                    return "Enter valid Gmail";
                  }

                  return null;
                },
                decoration: const InputDecoration(
                  labelText: "Gmail",
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 24),

              // Send OTP Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _sendOtp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C4EFF),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("Send OTP"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
