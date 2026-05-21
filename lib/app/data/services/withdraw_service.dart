import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:life_boost_bd/app/core/config/api_url.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WithdrawService {

  // ১. উইথড্র রিকোয়েস্ট পাঠানোর মেথড
  Future<Map<String, dynamic>> sendWithdrawRequest({
    required String amount,
    required String method,
    required String accountNumber,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await http.post(
        Uri.parse(ApiUrl.withdrawRequest),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
        body: {
          'amount': amount,
          'method': method,
          'account_number': accountNumber,
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {'status': false, 'message': 'সার্ভারের সাথে সংযোগ বিচ্ছিন্ন: $e'};
    }
  }

  // ২. উইথড্র হিস্ট্রি দেখার মেথড
  Future<Map<String, dynamic>> getWithdrawHistory() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await http.get(
        Uri.parse(ApiUrl.withdrawHistory), // নিশ্চিত করুন ApiUrl এ এই লিঙ্কটি আছে
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {'status': false, 'message': 'হিস্ট্রি লোড করতে সমস্যা হয়েছে: $e'};
    }
  }
}