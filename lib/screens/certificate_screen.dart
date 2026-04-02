import 'package:flutter/material.dart';

class CertificateScreen extends StatelessWidget {
  final String userName;
  final String courseName;

  const CertificateScreen({
    super.key,
    required this.userName,
    required this.courseName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text("Certificate"),
        backgroundColor: const Color(0xFF6C4EFF),
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: const Color(0xFF6C4EFF), // purple border
              width: 3,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Title
              const Text(
                "Certificate of Completion",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6C4EFF), // deep purple
                ),
              ),

              const SizedBox(height: 30),

              // Subtitle
              const Text(
                "This is to certify that",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 15),

              // User Name
              Text(
                userName,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue, // royal blue
                ),
              ),

              const SizedBox(height: 15),

              // Middle text
              const Text(
                "has successfully completed the course",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 15),

              // Course name
              Text(
                courseName,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.green, // emerald green
                ),
              ),

              const SizedBox(height: 40),

              // Footer
              const Text(
                "SkillPath Learning Platform",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF6C4EFF), // purple
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
