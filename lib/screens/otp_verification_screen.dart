import 'package:flutter/material.dart';
import 'dart:async';
import '../services/user_service.dart';
import 'home_screen.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String name;
  final String email;
  final String phone;
  final String password;
  final bool isRegistration;

  const OtpVerificationScreen({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    this.isRegistration = true,
  });

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());

  bool _isVerifying = false;

  int _secondsRemaining = 30;
  Timer? _timer;

  String _currentOtp = "123456"; // fake OTP

  @override
  void initState() {
    super.initState();
    _startTimer();
    _showOtp();
  }

  void _showOtp() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("OTP: $_currentOtp")),
      );
    });
  }

  void _startTimer() {
    _secondsRemaining = 30;
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        timer.cancel();
      } else {
        setState(() {
          _secondsRemaining--;
        });
      }
    });
  }

  void _resendOtp() {
    setState(() {
      _currentOtp = "123456"; // new fake OTP
    });

    _startTimer();
    _showOtp();
  }

  Future<void> _verifyOtp() async {
    final otp = _controllers.map((c) => c.text).join();

    if (otp.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter complete OTP')),
      );
      return;
    }

    setState(() => _isVerifying = true);

    await Future.delayed(const Duration(seconds: 1));

    if (otp == _currentOtp) {
      if (widget.isRegistration) {
        await UserService.registerUser(
          name: widget.name,
          email: widget.email,
          password: widget.password,
          phone: widget.phone,
        );
      }

      if (!mounted) return;
      final userName = await UserService.getUserName();

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => HomeScreen(userName: userName),
        ),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid OTP")),
      );
    }

    setState(() => _isVerifying = false);
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canResend = _secondsRemaining == 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Verify OTP"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Text(
              "Enter OTP",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // OTP boxes
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(6, (index) {
                return SizedBox(
                  width: 40,
                  child: TextField(
                    controller: _controllers[index],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    maxLength: 1,
                    decoration: const InputDecoration(counterText: ""),
                  ),
                );
              }),
            ),

            const SizedBox(height: 30),

            // Verify button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _isVerifying ? null : _verifyOtp,
                child: _isVerifying
                    ? const CircularProgressIndicator()
                    : const Text("Verify OTP"),
              ),
            ),

            const SizedBox(height: 20),

            // Resend section
            TextButton(
              onPressed: canResend ? _resendOtp : null,
              child: Text(
                canResend ? "Resend OTP" : "Resend in $_secondsRemaining sec",
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
