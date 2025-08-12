import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ProfileService {
  final String baseUrl = "http://192.168.224.163:8000"; // replace with your backend URL

  Future<Map<String, dynamic>> fetchProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('access_token');

    if (token == null) throw Exception("No access token found");

    final response = await http.get(
      Uri.parse('$baseUrl/api/profile/'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Failed to load profile data");
    }
  }

  // static Future<bool>deleteAccount(String token) async {
  //   final url = Uri.parse('$baseUrl/api/delete-account/');

  //   final response = await http.delete(
  //     url,
  //     headers: {
  //       'Authorization': 'Bearer $token', // or Token token_value
  //       'Content-Type': 'application/json',
  //     },
  //   );

  //   if (response.statusCode == 204) {
  //     return true;
  //   } else {
  //     print("Delete failed: ${response.body}");
  //     return false;
  //   }
  // }


  Future<void> deleteAccount() async {
  final prefs = await SharedPreferences.getInstance();
  final userToken = prefs.getString('access_token');

  if (userToken == null) {
    throw Exception('User not authenticated');
  }

  final response = await http.delete(
    Uri.parse("$baseUrl/api/delete-account/"),
    headers: {
      'Authorization': 'Bearer $userToken',
      'Content-Type': 'application/json',
    },
  );

  if (response.statusCode == 204) {
    print("Account deleted successfully");
    await prefs.clear(); // clear saved tokens and data
  } else {
    throw Exception('Failed to delete account: ${response.body}');
  }
}

}
