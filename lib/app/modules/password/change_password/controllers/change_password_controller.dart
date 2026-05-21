import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/data/services/password_services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../widgets/common/custom_toast.dart';

class ChangePasswordController extends GetxController {
  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  var isOldVisible = false.obs;
  var isNewVisible = false.obs;
  var isConfirmVisible = false.obs;

  var isLoading = false.obs;

  final service = ForgotPasswordServices();

  /// Change Password Function
  Future<void> changePassword() async {
    final oldPassword = oldPasswordController.text.trim();
    final newPassword = newPasswordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    /// =========================
    /// Validation
    /// =========================

    if (oldPassword.isEmpty) {
      AppToast.show("পুরাতন পাসওয়ার্ড লিখুন");
      return;
    }

    if (newPassword.isEmpty) {
      AppToast.show("নতুন পাসওয়ার্ড লিখুন");
      return;
    }

    if (confirmPassword.isEmpty) {
      AppToast.show("কনফার্ম পাসওয়ার্ড লিখুন");
      return;
    }

    if (newPassword.length < 6) {
      AppToast.show("পাসওয়ার্ড কমপক্ষে ৬ অক্ষরের হতে হবে");
      return;
    }

    if (newPassword != confirmPassword) {
      AppToast.show("নতুন পাসওয়ার্ড দুটি মিলছে না!");
      return;
    }

    if (oldPassword == newPassword) {
      AppToast.show("পুরাতন এবং নতুন পাসওয়ার্ড একই হতে পারবে না");
      return;
    }

    try {
      isLoading.value = true;

      /// Get Token
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      print("Token => $token");

      if (token == null || token.isEmpty) {
        AppToast.show("লগইন টোকেন পাওয়া যায়নি");
        return;
      }

      /// Request Data
      final data = {
        'old_password': oldPassword,
        'new_password': newPassword,
        'new_password_confirmation': confirmPassword,
      };

      print("Request Data => $data");

      /// API Call
      final response = await service.updatePassword(data, token);

      print("Status Code => ${response?.statusCode}");
      print("Response Body => ${response?.body}");

      if (response == null) {
        AppToast.show("সার্ভার রেসপন্স পাওয়া যায়নি");
        return;
      }

      final result = jsonDecode(response.body);

      /// Success
      if (response.statusCode == 200) {
        Get.back();
        AppToast.show(result['message'] ?? "পাসওয়ার্ড সফলভাবে পরিবর্তন হয়েছে");

        /// Clear Fields
        oldPasswordController.clear();
        newPasswordController.clear();
        confirmPasswordController.clear();
      }
      /// Error
      else {
        AppToast.show(result['message'] ?? "কিছু ভুল হয়েছে!");
      }
    } catch (e) {
      print("Change Password Error => $e");
      AppToast.show("সার্ভার এরর!");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
