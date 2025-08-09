import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class NotificationService {
  final String baseUrl = "http://192.168.100.142:8000"; // Your backend URL

  Future<List<Map<String, dynamic>>> fetchNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    if (token == null) throw Exception("No access token found");

    final response = await http.get(
      Uri.parse('$baseUrl/api/notifications/'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return List<Map<String, dynamic>>.from(data);
    } else {
      throw Exception('Failed to fetch notifications');
    }
  }

  Future<bool> sendMessage(String message) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    if (token == null) throw Exception("No access token found");

    final response = await http.post(
      Uri.parse('$baseUrl/api/notifications/'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'message': message,
        // no receiver needed for user; backend assigns admin as receiver automatically
      }),
    );
    return response.statusCode == 201;
  }


  Future<bool> deleteNotification(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    if (token == null) throw Exception("No access token found");
    final response = await http.delete(Uri.parse('$baseUrl/api/notifications/$id/'),
        headers: {
          'Authorization': 'Bearer $token', // Add auth token if needed
          'Content-Type': 'application/json',
        });

    return response.statusCode == 204;
  }
}
