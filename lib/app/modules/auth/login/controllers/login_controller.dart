import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/data/services/auth_service.dart';
import 'package:life_boost_bd/app/routes/app_pages.dart';
import 'package:life_boost_bd/app/widgets/common/custom_toast.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  final AuthService _authService = AuthService();
  final formKey = GlobalKey<FormState>();

  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;
  var isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  String? validatePhone(String? value) {
    if (value == null || value.isEmpty) return "মোবাইল নাম্বার লিখুন";
    if (!RegExp(r'^01[3-9]\d{8}$').hasMatch(value)) {
      return "সঠিক ১১ ডিজিটের মোবাইল নাম্বার দিন";
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return "পাসওয়ার্ড লিখুন";
    if (value.length < 6) return "পাসওয়ার্ড কমপক্ষে ৬ অক্ষরের হতে হবে";
    return null;
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      print("===== Login Started =====");

      // ইনপুট ডাটা প্রিন্ট
      print("Phone: ${phoneController.text.trim()}");
      print("Password: ${passwordController.text.trim()}");

      // কিবোর্ড ক্লোজ করা
      FocusManager.instance.primaryFocus?.unfocus();

      // এপিআই কল করা হচ্ছে
      final response = await _authService.login(
        phoneController.text.trim(),
        passwordController.text.trim(),
      );

      // পুরো response প্রিন্ট
      print("Login Response: $response");

      if (response['status'] == true) {
        print("Login Success");

        // 🔥 ১. রেসপন্স থেকে টোকেনটি নেওয়া
        String? token = response['access_token'];

        print("Token: $token");

        if (token != null) {
          // 🔥 ২. SharedPreferences-এ টোকেন সেভ করা
          SharedPreferences prefs = await SharedPreferences.getInstance();

          await prefs.setString('token', token);

          print("Token Saved Successfully");

          // (ঐচ্ছিক) ইউজারের অন্যান্য ডাটা সেভ করতে চাইলে:
          // await prefs.setString('user_name', response['data']['name']);
          // await prefs.setString('user_phone', response['data']['phone']);
        }

        // লগইন সফল মেসেজ
        print("Message: ${response['message']}");

        AppToast.show(response['message'] ?? "লগইন সফল হয়েছে!");

        // হোম পেজে নিয়ে যাওয়া
        Get.offAllNamed(Routes.HOME);

      } else {
        print("Login Failed");

        print("Error Message: ${response['message']}");

        // ভুল পাসওয়ার্ড বা অন্য কোনো এরর আসলে
        AppToast.show(
          response['message'] ?? "ফোন নম্বর অথবা পাসওয়ার্ড ভুল!",
          isError: true,
        );
      }

    } catch (e) {
      print("Login Error: $e");

      AppToast.show(
        "সার্ভারের সাথে সংযোগ করা সম্ভব হচ্ছে না!",
        isError: true,
      );
    } finally {
      isLoading.value = false;

      print("===== Login Finished =====");
    }
  }



}