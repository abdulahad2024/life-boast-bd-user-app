import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class RankingServices {
  static var client = http.Client();

  static Future<List<dynamic>?> fetchLeaderboard(String url) async {
    try {
      // ১. টোকেন সংগ্রহ
      final prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      print("Requesting URL: $url");
      print("Token found: ${token != null ? 'Yes' : 'No'}");

      // ২. এপিআই কল
      var response = await client.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}"); // এটি চেক করুন, সার্ভার কী মেসেজ দিচ্ছে

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        return data['data'];
      } else if (response.statusCode == 401) {
        print("Error: Unauthorized. আপনার টোকেনটি সঠিক নয় বা এক্সপায়ার হয়েছে।");
        return null;
      } else {
        print("Error: Server responded with status ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("RankingServices Error: $e");
      return null;
    }
  }
}