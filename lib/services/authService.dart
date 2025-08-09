import '../api/auth_api.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
 static Future<Map<String, dynamic>> registerUser({
    required String fullName,
    required String phone,
    required String idNumber,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final response = await AuthApi.post('/api/register/', {
        "username": fullName,
        "phone": phone,
        "national_id": idNumber,
        "password": password,
        "confirm_password": confirmPassword,
      });

      if (response.statusCode == 201) {
        return {
          "success": true,
          "message": "Registered successfully. Proceed to login."
        };
      } else {
        final decoded = jsonDecode(response.body);
        String errorMessage = decoded is Map
            ? decoded.values.map((e) => e.toString()).join(', ')
            : decoded.toString();

        return {
          "success": false,
          "message": errorMessage,
        };
      }
    } catch (e) {
      return {
        "success": false,
        "message": "Network error. Please try again later.",
      };
    }
  }


  static Future<Map<String, dynamic>> loginUser({
  required String phone,
  required String password,
}) async {
  try {
    final response = await AuthApi.post('/api/login/', {
      "phone": phone,
      "password": password,
    });

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final accessToken = data['access'];
      final refreshToken = data['refresh'];
      final usernameFromLogin = data['user']['username'];
      final userId = data['user']['id'];

      // print(data);

      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('access_token', accessToken);
      await prefs.setString('refresh_token', refreshToken);
      await prefs.setString('username', usernameFromLogin);
      await prefs.setString('userId', userId.toString());

      return {
        "success": true,
        "message": "Login successful.",
        "user": data['user'],
      };
    } else {
      final decoded = jsonDecode(response.body);
      String errorMessage = decoded is Map
          ? decoded.values.map((e) => e.toString()).join(', ')
          : decoded.toString();

      return {
        "success": false,
        "message": errorMessage,
      };
    }
  } catch (e) {
    return {
      "success": false,
      "message": "Network error. Please try again later.",
    };
  }
}

}


  // static Future<Map<String, dynamic>> loginUser({
  //   required String phone,
  //   required String password,
  // }) async {
  //   try {
  //     final response = await AuthApi.post('/api/login/', {
  //       "phone": phone,
  //       "password": password,
  //     });

  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);

  //       // final accessToken = data['access'];
  //       // final refreshToken = data['refresh'];

  //       return {
  //         "success": true,
  //         "message": "Login successful.",
  //         "access": data['access'],
  //         "refresh": data['refresh'],
  //         "user": data['user'],
  //       };
  //     } else {
  //       final decoded = jsonDecode(response.body);
  //       String errorMessage = decoded is Map
  //           ? decoded.values.map((e) => e.toString()).join(', ')
  //           : decoded.toString();

  //       return {
  //         "success": false,
  //         "message": errorMessage,
  //       };
  //     }
  //   } catch (e) {
  //     return {
  //       "success": false,
  //       "message": "Network error. Please try again later.",
  //     };
  //   }
  // }

