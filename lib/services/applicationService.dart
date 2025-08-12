import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';


class LoanService {
  static const String _endpoint = '/api/apply-loan/';
  static const String baseUrl  = 'http://192.168.224.163:8000';
  

  static Future<bool> submitLoanApplication({
    required String amount,
    required File passportImage,
    required File nidaImageFront,
    required File nidaImageBack,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('access_token');

    var request = http.MultipartRequest(
      'POST',
      Uri.parse('http://172.16.28.149:8000$_endpoint'),
    );

    // Use Bearer instead of Token unless your backend expects otherwise
    request.headers['Authorization'] = 'Bearer $token';
    request.fields['loan_amount'] = amount;

    request.files.add(await http.MultipartFile.fromPath('passport_picture', passportImage.path));
    request.files.add(await http.MultipartFile.fromPath('nida_front', nidaImageFront.path));
    request.files.add(await http.MultipartFile.fromPath('nida_back', nidaImageBack.path));

    var response = await request.send();

    // Optional: You can read response body if you want
    final respStr = await response.stream.bytesToString();
    print('Loan Application Response: $respStr');

    return response.statusCode == 201;
  }

  


  Future<List<Map<String, dynamic>>> fetchPendingLoans() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final accessToken = prefs.getString('access_token');

      if (accessToken == null) {
        throw Exception('User not authenticated');
      }

      final response = await http.get(
        Uri.parse('$baseUrl/api/user/loan-applications/'),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((loan) => {
          'loan_amount': loan['loan_amount'],
          'submitted_date': loan['submitted_at'],
          'status': loan['status'],
          'id': loan['id'],
        }).toList();
      } else {
        throw Exception('Failed to load loans: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to connect to the server: $e');
    }
  }



  // Future<String> uploadReceipt(String loanId, XFile receiptFile) async {
  //   try {
  //     final prefs = await SharedPreferences.getInstance();
  //     final accessToken = prefs.getString('access_token');

  //     if (accessToken == null) {
  //       throw Exception('User not authenticated');
  //     }

  //     var request = http.MultipartRequest(
  //       'POST',
  //       Uri.parse('$baseUrl/api/loans/$loanId/receipt/'), // Adjust endpoint as needed
  //     );

  //     // Add authorization header (consistent with your existing style)
  //     request.headers['Authorization'] = 'Bearer $accessToken';

  //     // Add the receipt file
  //     request.files.add(await http.MultipartFile.fromPath(
  //       'receipt', // Field name should match your API
  //       receiptFile.path,
  //     ));

  //     var response = await request.send();
  //     final respStr = await response.stream.bytesToString();

  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       // Parse the response to get the receipt URL
  //       final responseData = json.decode(respStr);
  //       return responseData['receipt_url']; // Adjust based on your API response
  //     } else {
  //       throw Exception('Failed to upload receipt: ${response.statusCode} - $respStr');
  //     }
  //   } catch (e) {
  //     throw Exception('Failed to upload receipt: $e');
  //   }
  // }




  Future<String> uploadReceipt(XFile receiptFile) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final accessToken = prefs.getString('access_token');

    if (accessToken == null) {
      throw Exception('User not authenticated');
    }

    var request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/api/loan-applications/upload-receipt/'),
    );

    // Add authorization header
    request.headers['Authorization'] = 'Bearer $accessToken';

    // Add the receipt image file
    request.files.add(await http.MultipartFile.fromPath(
      'receipt_image',  // Field name your API expects
      receiptFile.path,
    ));

    var response = await request.send();
    final respStr = await response.stream.bytesToString();

    if (response.statusCode == 200 || response.statusCode == 201) {
      final responseData = json.decode(respStr);

      final receiptUrl = responseData['receipt_url'];
      if (receiptUrl != null && receiptUrl is String && receiptUrl.isNotEmpty) {
        return receiptUrl;
      } else {
        throw Exception('Receipt URL missing or invalid in response.');
      }
    } else {
      throw Exception('Failed to upload receipt: ${response.statusCode} - $respStr');
    }
  } catch (e) {
    throw Exception('Failed to upload receipt: $e');
  }
}




  String formatLoanAmount(dynamic amount) {
    try {
      final numValue = amount is num ? amount : double.tryParse(amount.toString()) ?? 0;
      final formatted = numValue.toStringAsFixed(0).replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
        (Match m) => '${m[1]},',
      );
      return 'Tsh $formatted';
    } catch (e) {
      return 'Tsh ${amount.toString()}';
    }
  }

  String formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }
}

