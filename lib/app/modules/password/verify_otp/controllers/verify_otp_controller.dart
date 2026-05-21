import 'dart:async';
import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../../data/services/password_services.dart';
import '../../../../routes/app_pages.dart';
import '../../../../widgets/common/custom_toast.dart';

class VerifyOtpController extends GetxController {
  final c1 = TextEditingController();
  final c2 = TextEditingController();
  final c3 = TextEditingController();
  final c4 = TextEditingController();

  String get otpCode => c1.text + c2.text + c3.text + c4.text;

  var isLoading = false.obs;
  String? email;

  final ForgotPasswordServices forgotPasswordServices =
      ForgotPasswordServices();

  RxInt timerSeconds = 60.obs;
  Timer? _timer;
  var isResendAvailable = false.obs;

  @override
  void onInit() {
    super.onInit();

    email = Get.arguments ?? '';
    if (email == null) {
      debugPrint("সতর্কতা: ইমেইল পাওয়া যায়নি!");
    }
    startTimer();
  }

  Future<void> verifyOtp() async {
    if (otpCode.length < 4) {
      AppToast.show("অনুগ্রহ করে সম্পূর্ণ ৪ সংখ্যার কোড লিখুন");
      return;
    }

    try {
      isLoading.value = true;

      final response = await forgotPasswordServices.verifyResetOtp(
        email!,
        otpCode,
      );

      final result = jsonDecode(response!.body);

      if (response.statusCode == 200) {
        AppToast.show("ওটিপি সফলভাবে যাচাই হয়েছে!");

        Get.toNamed(
          Routes.RESET_PASSWORD,
          arguments: {'email': email, 'otp': otpCode},
        );
      } else {
        String errorMsg =
            result['messages'] ?? "ওটিপি যাচাই করতে ব্যর্থ হয়েছে!";
        AppToast.show(errorMsg);
      }
    } catch (e) {
      debugPrint("OTP Verify Error: $e");
      String finalError = e.toString().replaceAll("Exception: ", "");
      AppToast.show(finalError);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resendOtp() async {
    if (email == null) return;

    try {
      isLoading.value = true;
      final response = await forgotPasswordServices.resendOtp(email!);

      if (response?.statusCode == 200) {
        AppToast.show("নতুন ওটিপি পাঠানো হয়েছে!");
      }
    } catch (e) {
      AppToast.show("ওটিপি পুনরায় পাঠাতে ব্যর্থ হয়েছে");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    c1.dispose();
    c2.dispose();
    c3.dispose();
    c4.dispose();
    super.onClose();
  }

  void startTimer() {
    timerSeconds.value = 60;
    isResendAvailable.value = false;

    _timer?.cancel();

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (timerSeconds.value > 0) {
        timerSeconds.value--;
      } else {
        isResendAvailable.value = true;
        _timer?.cancel();
      }
    });
  }

  String get timerText {
    int minutes = timerSeconds.value ~/ 60;
    int seconds = timerSeconds.value % 60;

    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }
}
