import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiResponse {
  final bool success;
  final dynamic data;
  final String? error;

  ApiResponse({required this.success, this.data, this.error});

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      success: json['success'] ?? false,
      data: json['data'],
      error: json['message'],
    );
  }

  factory ApiResponse.error(String message) {
    return ApiResponse(success: false, error: message, data: null);
  }
}

class ApiService {
  // ======================= BASE URL =========================
  static String get baseUrl {
    if (kIsWeb) {
      return "http://localhost:8088/api";
    }
    return "http://10.42.69.175:8088/api"; // your real phone IP
  }

  // ======================= ENDPOINTS ========================
  static const String registerEndpoint = "/auth/register";
  static const String loginEndpoint = "/auth/login";
  static const String sendOtpEndpoint = "/auth/send-otp";
  static const String verifyOtpEndpoint = "/auth/verify-otp";
  static const String resendOtpEndpoint = "/auth/resend-otp";

  // ======================= HEADERS ==========================
  static Map<String, String> get headers => {
        "Content-Type": "application/json",
        "Accept": "application/json",
      };

  static Map<String, String> authHeaders(String token) => {
        ...headers,
        "Authorization": "Bearer $token",
      };

  // ======================= ERROR HANDLER =====================
  static String _handleError(dynamic e) {
    if (e.toString().contains("Failed host lookup") ||
        e.toString().contains("Connection refused") ||
        e.toString().contains("Failed to fetch")) {
      return "Backend server is not running. Please start the Spring Boot server on port 8088.";
    }
    return "Unexpected error: $e";
  }

  // ======================= REGISTER ===========================
  static Future<ApiResponse> register({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      final url = Uri.parse("$baseUrl$registerEndpoint");

      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode({
          "name": name,
          "email": email,
          "password": password,
          "phone": phone,
        }),
      );

      return ApiResponse.fromJson(jsonDecode(response.body));
    } catch (e) {
      return ApiResponse.error(_handleError(e));
    }
  }

  // ======================== LOGIN =============================
  static Future<ApiResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      final url = Uri.parse("$baseUrl$loginEndpoint");

      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode({"email": email, "password": password}),
      );

      return ApiResponse.fromJson(jsonDecode(response.body));
    } catch (e) {
      return ApiResponse.error(_handleError(e));
    }
  }

  // ======================== SEND OTP ==========================
  static Future<ApiResponse> sendOtp({
    required String email,
    required String phone,
  }) async {
    try {
      final url = Uri.parse("$baseUrl$sendOtpEndpoint");

      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode({"email": email, "phone": phone}),
      );

      return ApiResponse.fromJson(jsonDecode(response.body));
    } catch (e) {
      return ApiResponse.error(_handleError(e));
    }
  }

  // ======================== RESEND OTP ==========================
  static Future<ApiResponse> resendOtp({required String email}) async {
    try {
      final url = Uri.parse("$baseUrl$resendOtpEndpoint");

      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode({"email": email}),
      );

      return ApiResponse.fromJson(jsonDecode(response.body));
    } catch (e) {
      return ApiResponse.error(_handleError(e));
    }
  }

  // ======================== VERIFY OTP ==========================
  static Future<ApiResponse> verifyOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final url = Uri.parse("$baseUrl$verifyOtpEndpoint");

      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode({"email": email, "otp": otp}),
      );

      return ApiResponse.fromJson(jsonDecode(response.body));
    } catch (e) {
      return ApiResponse.error(_handleError(e));
    }
  }
}

