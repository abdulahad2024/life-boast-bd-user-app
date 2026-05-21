import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:life_boost_bd/app/core/config/api_url.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EarningHistoryService {

  // ১. নির্দিষ্ট টাইমের ইনকাম হিস্ট্রি লিস্ট আনার জন্য (টাইপ সহ)
  Future<Map<String, dynamic>?> fetchIncomeHistory(String token, String type) async {
    try {
      // ApiUrl.myIncomeHistory এর সাথে কুয়েরি প্যারামিটার যোগ করা হয়েছে
      final response = await http.get(
        Uri.parse("${ApiUrl.myIncomeHistory}?type=$type"),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        return null;
      }
    } catch (e) {
      print("ইনকাম হিস্ট্রি সার্ভিস এরর: $e");
      return null;
    }
  }

  Future<Map<String, dynamic>?> fetchIncomeSummary(
      String token,
      String type,
      ) async {

    try {

      final response = await http.get(

        Uri.parse(
          "${ApiUrl.myIncomeSummary}?type=$type",
        ),

        headers: {

          'Content-Type': 'application/json',

          'Accept': 'application/json',

          'Authorization': 'Bearer $token',
        },
      );

      print("Income Summary Status: ${response.statusCode}");
      print("Income Summary Body: ${response.body}");

      if (response.statusCode == 200) {

        final Map<String, dynamic> data =
        json.decode(response.body);

        return data;

      } else {

        print(
          "Income Summary Failed: ${response.statusCode}",
        );

        return {
          'status': false,
          'message': 'সার্ভার সমস্যা হয়েছে'
        };
      }

    } catch (e) {

      print("ইনকাম সামারি সার্ভিস এরর: $e");

      return {
        'status': false,
        'message': 'নেটওয়ার্ক সমস্যা হয়েছে'
      };
    }
  }

}