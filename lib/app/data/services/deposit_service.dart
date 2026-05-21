import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:life_boost_bd/app/core/config/api_url.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DepositService {

  // ডিপোজিট রিকোয়েস্ট পাঠানো
  Future<Map<String, dynamic>> sendDepositRequest({
    required String amount,
    required String method,
    required String senderNumber,
    required String transactionId,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await http.post(
        Uri.parse(ApiUrl.depositRequest),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
        body: {
          'amount': amount,
          'method': method,
          'sender_number': senderNumber,
          'transaction_id': transactionId,
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {'status': false, 'message': 'সার্ভারের সাথে সংযোগ বিচ্ছিন্ন: $e'};
    }
  }

  // ডিপোজিট হিস্ট্রি দেখা
  Future<Map<String, dynamic>> getDepositHistory() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await http.get(
        Uri.parse(ApiUrl.depositHistory),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'status': false, 'message': 'Error: $e'};
    }
  }
}