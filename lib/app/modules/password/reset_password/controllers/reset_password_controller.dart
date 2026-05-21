import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/data/services/password_services.dart';

import '../../../../routes/app_pages.dart';
import '../../../../widgets/common/custom_toast.dart';

class ResetPasswordController extends GetxController {
  var isLoading = false.obs;

  var isOldVisible = false.obs;
  var isNewVisible = false.obs;

  String? email;
  String? otp;

  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final ForgotPasswordServices forgotPasswordServices =
      ForgotPasswordServices();

  @override
  void onInit() {
    super.onInit();
    getData();
  }

  void getData() {
    email = Get.arguments['email'];
    otp = Get.arguments['otp'];
  }

  Future<void> resetPassword() async {
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (password.isEmpty) {
      AppToast.show("অনুগ্রহ করে পাসওয়ার্ড লিখুন");
      return;
    }

    if (confirmPassword.isEmpty) {
      AppToast.show("অনুগ্রহ করে পাসওয়ার্ড নিশ্চিত করুন");
      return;
    }

    try {
      isLoading.value = true;

      var data = {
        "email": email,
        "otp": otp,
        "password": password,
        "password_confirmation": confirmPassword,
      };

      final response = await forgotPasswordServices.resetPassword(data);

      final result = jsonDecode(response!.body);

      if (response.statusCode == 200) {
        AppToast.show("পাসওয়ার্ড সফলভাবে পরিবর্তন হয়েছে!");

        Get.offAllNamed(Routes.LOGIN);

        passwordController.clear();
        confirmPasswordController.clear();

        isLoading.value = false;
      } else {
        String errorMsg =
            result['messages'] ?? "পাসওয়ার্ড পরিবর্তন করতে ব্যর্থ হয়েছে!";

        AppToast.show(errorMsg);

        isLoading.value = false;
      }
    } catch (e) {
      isLoading.value = false;

      debugPrint("Reset Password Error: $e");

      AppToast.show("অপ্রত্যাশিত একটি সমস্যা হয়েছে। আবার চেষ্টা করুন।");
    }
  }
}
