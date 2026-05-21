import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:life_boost_bd/app/core/config/api_url.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {

  // ১. রেজিস্ট্রেশন (Signup)
  Future<Map<String, dynamic>> signup({
    required String name,
    required String phone,
    required String email,
    required String password,
    required String address,
    required String country,
    required String gender,
    String? affiliateCode,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiUrl.register),
        headers: {
          'Accept': 'application/json', // এটি যোগ করা বাধ্যতামূলক
        },

        body: {
          'name': name,
          'phone': phone,
          'email': email,
          'password': password,
          'address': address,
          'country': country,
          'gender': gender,
          if (affiliateCode != null) 'affiliate_code': affiliateCode,
        },
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'status': false, 'message': 'Connection Error: $e'};
    }
  }

  // ২. লগইন (Login)
// AuthService-এর লগইন মেথড
  Future<Map<String, dynamic>> login(String phone, String password) async {
    try {
      final response = await http.post(
        Uri.parse(ApiUrl.login),
        headers: {
          'Accept': 'application/json', // এটি যোগ করা বাধ্যতামূলক
        },
        body: {
          'phone': phone,
          'password': password,
        },
      );

      // সরাসরি রিটার্ন করে দিন, ফাঁকা if-block এর দরকার নেই
      return jsonDecode(response.body);

    } catch (e) {
      return {'status': false, 'message': 'Login failed: $e'};
    }
  }

  // ৩. প্রোফাইল ডাটা গেট করা (Get Profile)
  Future<Map<String, dynamic>> getProfile() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await http.get(
        Uri.parse(ApiUrl.profile),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'status': false, 'message': 'Error fetching profile'};
    }
  }

  Future<Map<String, dynamic>> updateProfile({
    String? name,
    String? address,
    String? gender,
    File? image,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      var request = http.MultipartRequest('POST', Uri.parse(ApiUrl.updateProfile));
      request.headers.addAll({
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      });

      if (name != null) request.fields['name'] = name;
      if (address != null) request.fields['address'] = address;
      if (gender != null) request.fields['gender'] = gender;

      if (image != null) {
        request.files.add(await http.MultipartFile.fromPath('profile_image', image.path));
      }

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);
      return jsonDecode(response.body);
    } catch (e) {
      return {'status': false, 'message': 'Update failed: $e'};
    }
  }

  // ৫. পাসওয়ার্ড পরিবর্তন (Change Password)
  Future<Map<String, dynamic>> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await http.post(
        Uri.parse(ApiUrl.changePassword),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
        body: {
          'old_password': oldPassword,
          'new_password': newPassword,
          'new_password_confirmation': confirmPassword,
        },
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'status': false, 'message': 'Change password failed'};
    }
  }

  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }



  Future<Map<String, dynamic>> deleteAccount() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await http.delete(
        Uri.parse(ApiUrl.deleteAccount), // আপনার ডিলিট API URL
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {'status': false, 'message': 'Connection Error: $e'};
    }
  }




}