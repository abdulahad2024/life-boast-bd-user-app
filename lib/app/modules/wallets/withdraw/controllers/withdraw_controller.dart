import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/helper/helper.dart';
import 'package:life_boost_bd/app/data/services/withdraw_service.dart';
import 'package:life_boost_bd/app/modules/auth/profile_view/controllers/profile_view_controller.dart';
import '../../../../widgets/common/custom_toast.dart' show AppToast;

class WithdrawController extends GetxController {
  final WithdrawService _withdrawService = WithdrawService();

  var selectedMethod = ''.obs;
  var isLoading = false.obs;
  var inputAmount = 0.0.obs;

// Dropdown madhye Bangla dakhvanyasathi list badla
  final List<String> paymentMethods = ['বিকাশ', 'নগদ', 'রকেট'];

  final List<double> quickAmounts = [
    50, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000
  ];

  final phoneController = TextEditingController();
  final amountController = TextEditingController();

  void selectQuickAmount(double amount) {
    inputAmount.value = amount;
    amountController.text = amount.toInt().toString();
  }

  void setMethod(String? method) {
    if (method != null) {
      selectedMethod.value = method;
    }
  }

  // উইথড্র রিকোয়েস্ট ফাংশন
  Future<void> withdrawRequest() async {
    print("=== উইথড্র প্রসেস শুরু হয়েছে ===");
    print("সিলেক্টেড মেথড: ${selectedMethod.value}");
    print("অ্যাকাউন্ট নম্বর: ${phoneController.text.trim()}");
    print("পরিমাণ (টেক্সট): ${amountController.text.trim()}");

    // ১. ভ্যালিডেশন চেক
    if (selectedMethod.value.isEmpty) {
      print("ভ্যালিডেশন এরর: পেমেন্ট মেথড সিলেক্ট করা হয়নি।");
      AppToast.show("দয়া করে একটি পেমেন্ট মেথড সিলেক্ট করুন", isError: true);
      return;
    }

    if (phoneController.text.isEmpty) {
      print("ভ্যালিডেশন এরর: নম্বর অথবা পরিমাণ খালি।");
      AppToast.show("মোবাইল নম্বর দিন", isError: true);
      return;
    }

    if (phoneController.text.trim().length != 11) {
      AppToast.show("দয়া করে সঠিক ১১ ডিজিটের মোবাইল নম্বর দিন", isError: true);
      return;
    }

    double? amount = double.tryParse(amountController.text.trim());
    if (amount == null || amount < 50) {
      print("ভ্যালিডেশন এরর: পরিমাণ ইনভ্যালিড অথবা ৫০ টাকার কম ($amount)");
      AppToast.show("সর্বনিম্ন 50 টাকা উত্তোলন করা যাবে", isError: true);
      return;
    }

    try {
      isLoading.value = true;
      print("সার্ভারে রিকোয়েস্ট পাঠানো হচ্ছে...");

      final response = await _withdrawService.sendWithdrawRequest(
        amount: amountController.text.trim(),
        method: selectedMethod.value,
        accountNumber: phoneController.text.trim(),
      );

      print("সার্ভার রেসপন্স: $response");

      if (response['status'] == true) {
        print("উইথড্র রিকোয়েস্ট সফল! স্ক্রিন ব্যাক করা হচ্ছে এবং ডেটা ক্লিয়ার করা হচ্ছে।");
        Get.back();

        final ProfileViewController profileController = Get.find();
        profileController.fetchUserProfile();

        showCustomDialog(
          title: "সফল!",
          message: response['message'] ??  "সফল হয়েছে।",
        );

        // সফল হলে সব রিসেট
        amountController.clear();
        phoneController.clear();
        selectedMethod.value = '';
        inputAmount.value = 0.0;
      } else {
        print("সার্ভার রিকোয়েস্ট রিজেক্ট করেছে। মেসেজ: ${response['message']}");
        showCustomDialog(
          isError: true,
          title: "সফল!",
          message: response['message'] ??  "সফল হয়েছে।",
        );


      }
    } catch (e) {
      print("ক্যাচ (Catch) এরর: সার্ভারের সাথে যোগাযোগে সমস্যা হয়েছে। এরর ডিটেইলস: $e");
      AppToast.show("সার্ভারের সাথে সংযোগ করা সম্ভব হচ্ছে না", isError: true);
    } finally {
      isLoading.value = false;
      print("=== উইথড্র প্রসেস শেষ হয়েছে ===");
    }
  }
  @override
  void onClose() {
    phoneController.dispose();
    amountController.dispose();
    super.onClose();
  }
}