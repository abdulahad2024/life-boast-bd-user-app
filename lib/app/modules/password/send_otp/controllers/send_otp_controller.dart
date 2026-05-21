import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../data/services/password_services.dart';
import '../../../../routes/app_pages.dart';
import '../../../../widgets/common/custom_toast.dart';

class SendOtpController extends GetxController {
  final ForgotPasswordServices forgotPasswordServices =
      ForgotPasswordServices();

  final RxBool isLoading = false.obs;
  final emailController = TextEditingController();

  Future<void> forgotPassword() async {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      AppToast.show("অনুগ্রহ করে আপনার ইমেইল লিখুন");
      return;
    }

    if (!GetUtils.isEmail(email)) {
      AppToast.show("সঠিক ইমেইল ঠিকানা লিখুন");
      return;
    }

    try {
      isLoading.value = true;

      final response = await forgotPasswordServices.forgotPassword(email);

      final result = jsonDecode(response!.body);

      if (response.statusCode == 200) {
        AppToast.show("সফলভাবে ওটিপি পাঠানো হয়েছে!");
        Get.toNamed(Routes.VERIFY_OTP, arguments: email);
      } else {
        String errorMsg = result['messages'] ?? "ওটিপি পাঠাতে ব্যর্থ হয়েছে!";
        AppToast.show(errorMsg);
      }
    } catch (e) {
      debugPrint("Forgot Password Error: $e");
      AppToast.show("অপ্রত্যাশিত একটি সমস্যা হয়েছে। আবার চেষ্টা করুন।");
    } finally {
      isLoading.value = false;
    }
  }
}
