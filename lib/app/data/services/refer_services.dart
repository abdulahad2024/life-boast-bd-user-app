import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:life_boost_bd/app/core/config/api_url.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReferServices {

  Future<Map<String, dynamic>> activateAccount() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await http.post(
        Uri.parse(ApiUrl.activeAccount),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {
        'status': false,
        'message': 'সার্ভারের সাথে সংযোগ বিচ্ছিন্ন: $e'
      };
    }
  }

  Future<Map<String, dynamic>> getReferralMyNetwork() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await http.get(
        Uri.parse(ApiUrl.referralNetwork), // আপনার এপিআই এন্ডপয়েন্ট
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {
        'status': false,
        'message': 'নেটওয়ার্ক ডাটা লোড করতে সমস্যা হয়েছে: $e'
      };
    }
  }
}