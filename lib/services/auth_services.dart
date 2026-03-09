import 'dart:convert';
import 'package:http/http.dart' as https;

class AuthService {
  static const String _baseUrl = 'https://orbospa.com/api';

  // ─────────────────────────────────────────────
  // LOGIN API

  Future<Map<String, dynamic>> login(String mobileNo) async {
    try {
      final url = Uri.parse(
        '$_baseUrl/login?country_code=%2B91&contactNo=$mobileNo',
      );

      final request = https.Request('POST', url);
      final response = await request.send();
      final responseBody = await response.stream.bytesToString();
      final jsonResponse = jsonDecode(responseBody);

      if (response.statusCode == 200 && jsonResponse['success'] == true) {
        return {
          'success': true,
          'otp': jsonResponse['otp'],
          'message': jsonResponse['message'],
        };
      } else {
        return {
          'success': false,
          'message': jsonResponse['message'] ?? 'Login failed',
        };
      }
    } catch (e) {
      print("⚠️ Login API Error: $e");
      return {
        'success': false,
        'message': 'Please enter a correct mobile number.',
      };
    }
  }

  // ─────────────────────────────────────────────
  // VERIFY OTP API
  // POST https://orbospa.com/api/verifyOtp?contactNo=XXXXXXXXXX&otp=XXXX
  // Response: { "success": true, "data": { "user": {...}, "token": "..." } }
  // ─────────────────────────────────────────────
  Future<Map<String, dynamic>> verifyOtp(String mobileNo, int otp) async {
    try {
      final url = Uri.parse(
        '$_baseUrl/verifyOtp?contactNo=$mobileNo&otp=$otp',
      );

      final request = https.Request('POST', url);
      final response = await request.send();
      final responseBody = await response.stream.bytesToString();
      final jsonResponse = jsonDecode(responseBody);

      if (response.statusCode == 200 && jsonResponse['success'] == true) {
        final data = jsonResponse['data'];
        final user = data['user'];
        final token = data['token'];

        return {
          'success': true,
          'token': token,
          'name': user['name'] ?? '',
          'email': user['email'] ?? '',
          'role': user['role'] ?? '',
          'id': user['id'],
        };
      } else {
        return {
          'success': false,
          'message': jsonResponse['message'] ?? 'OTP verification failed',
        };
      }
    } catch (e) {
      print("⚠️ VerifyOtp API Error: $e");
      return {
        'success': false,
        'message': 'Something went wrong. Try again.',
      };
    }
  }
}