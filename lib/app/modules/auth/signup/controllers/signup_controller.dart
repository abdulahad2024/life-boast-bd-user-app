import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/data/services/auth_service.dart';
import 'package:life_boost_bd/app/routes/app_pages.dart';
import 'package:life_boost_bd/app/widgets/common/custom_toast.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignupController extends GetxController {
  final AuthService _authService = AuthService(); // AuthService ডিক্লেয়ার করা
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final addressController = TextEditingController();
  final affiliateController = TextEditingController();
  final countryController = TextEditingController(text: "Bangladesh");

  var selectedGender = "Male".obs;
  var isLoading = false.obs;

  var isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void updateGender(String? value) {
    if (value != null) selectedGender.value = value;
  }

  /// =========================
  /// 🔥 API CALL: SIGNUP
  /// =========================

  Future<void> signup() async {
    if (!formKey.currentState!.validate()) return;



    try {
      isLoading.value = true;

      print("===== Signup Started =====");

      // পাঠানো ডাটা প্রিন্ট
      print("Name: ${nameController.text.trim()}");
      print("Phone: ${phoneController.text.trim()}");
      print("Email: ${emailController.text.trim()}");
      print("Address: ${addressController.text.trim()}");
      print("Country: ${countryController.text.trim()}");
      print("Gender: ${selectedGender.value}");
      print("Affiliate Code: ${affiliateController.text.trim()}");

      // API-তে ডাটা পাঠানো হচ্ছে
      final response = await _authService.signup(
        name: nameController.text.trim(),
        phone: phoneController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        address: addressController.text.trim(),
        country: countryController.text.trim(),
        gender: selectedGender.value,
        affiliateCode: affiliateController.text.trim().isEmpty
            ? null
            : affiliateController.text.trim(),
      );

      // পুরো response প্রিন্ট
      print("Signup Response: $response");

      // ফাংশনটিতে অবশ্যই 'async' থাকতে হবে
      if (response['status'] == true) {
        // সফল হলে
        print("Signup Success");

        // ১. রেসপন্স থেকে টোকেনটি নেওয়া
        String? token = response['access_token'];

        if (token != null) {
          // ২. SharedPreferences-এ টোকেন সেভ করা
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('token', token); // আপনার অ্যাপে টোকেনের যে 'key' ব্যবহার করেন, সেটি দিন

          // (ঐচ্ছিক) ইউজারের অন্যান্য ডাটাও যদি সেভ করতে চান:
          // await prefs.setString('user_name', response['data']['name']);
          // await prefs.setString('user_phone', response['data']['phone']);
        }

        AppToast.show(response['message'] ?? "রেজিস্ট্রেশন সফল হয়েছে!");
        print("Message: ${response['message']}");

        // ৩. যেহেতু টোকেন সেভ হয়ে গেছে, তাই লগইন পেজে না পাঠিয়ে সরাসরি হোম পেজে পাঠান
        Get.offAllNamed(Routes.HOME); // আপনার হোম পেজের রাউট দিন
      } else {
        print("Signup Failed");

        // ব্যাকএন্ড থেকে এরর আসলে
        if (response['errors'] != null) {
          Map errors = response['errors'];

          print("Errors: $errors");

          String firstError = errors.values.first[0];

          print("First Error: $firstError");

          AppToast.show(firstError);
        } else {
          print("Message: ${response['message']}");

          AppToast.show(response['message'] ?? "কিছু একটা ভুল হয়েছে!");
        }
      }
    } catch (e) {
      print("Error during signup: $e");

      AppToast.show("সার্ভারের সাথে সংযোগ বিচ্ছিন্ন হয়েছে!");
    } finally {
      isLoading.value = false;

      print("===== Signup Finished =====");
    }
  }
  /// =========================
  /// 🔥 VALIDATION METHODS
  /// =========================

  String? validateName(String? value) {
    if (value == null || value.isEmpty) return "আপনার পুরো নাম লিখুন";
    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.isEmpty) return "মোবাইল নাম্বার দিন";
    if (!RegExp(r'^01[3-9]\d{8}$').hasMatch(value)) {
      return "সঠিক ১১ ডিজিটের মোবাইল নাম্বার দিন";
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return "ইমেইল দিন";
    if (!GetUtils.isEmail(value)) return "সঠিক ইমেইল ফরম্যাট ব্যবহার করুন";
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return "পাসওয়ার্ড দিন";
    if (value.length < 6) return "পাসওয়ার্ড কমপক্ষে ৬ অক্ষরের হতে হবে";
    return null;
  }

  String? validateAddress(String? value) {
    if (value == null || value.isEmpty) return "আপনার ঠিকানা লিখুন";
    return null;
  }

  String? validateAffiliateCode(String? value) {
    // ১. চেক করা হচ্ছে ভ্যালু নাল বা খালি কি না
    if (value == null || value.trim().isEmpty) {
      return "অ্যাফিলিয়েট কোডটি দেওয়া বাধ্যতামূলক";
    }

    // ২. কোডটি সঠিক দৈর্ঘ্যের কি না তা চেক করা (আপনার প্রয়োজন অনুযায়ী দৈর্ঘ্য সেট করুন)
    if (value.trim().length < 8) {
      return "সঠিক অ্যাফিলিয়েট কোড দিন (নূন্যতম ৮ অক্ষর)";
    }

    return null; // সবকিছু ঠিক থাকলে কোনো এরর নেই
  }




}