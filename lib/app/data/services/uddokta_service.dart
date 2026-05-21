import 'dart:io';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:life_boost_bd/app/core/config/api_url.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UddoktaService extends GetxService {
  // আপনার লারাভেল এপিআই ইউআরএল

  Future<http.Response> submitApplication({
    required Map<String, String> body,
    File? passportImg, // ? মানে এটি নাল হতে পারে
    File? nidFrontImg,
    File? nidBackImg,
  }) async {
    try {
      var uri = Uri.parse(ApiUrl.uddoktaApply);
      var request = http.MultipartRequest('POST', uri);

      final prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      request.headers.addAll({
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      });

      request.fields.addAll(body);

      // ছবি যদি নাল না হয়, তবেই রিকোয়েস্টে যোগ হবে
      if (passportImg != null && passportImg.path.isNotEmpty) {
        request.files.add(await http.MultipartFile.fromPath('passport_image', passportImg.path));
      }
      if (nidFrontImg != null && nidFrontImg.path.isNotEmpty) {
        request.files.add(await http.MultipartFile.fromPath('nid_front', nidFrontImg.path));
      }
      if (nidBackImg != null && nidBackImg.path.isNotEmpty) {
        request.files.add(await http.MultipartFile.fromPath('nid_back', nidBackImg.path));
      }

      var streamedResponse = await request.send();
      return await http.Response.fromStream(streamedResponse);
    } catch (e) {
      throw Exception("সার্ভারের সাথে কানেক্ট করা যাচ্ছে না: $e");
    }
  }

  // হিস্ট্রি দেখার জন্য মেথড
  Future<http.Response> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    return await http.get(
      Uri.parse(ApiUrl.uddoktaHistory),
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      },
    );
  }
}