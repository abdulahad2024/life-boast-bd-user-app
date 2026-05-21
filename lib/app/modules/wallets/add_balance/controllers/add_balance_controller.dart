import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/data/services/deposit_service.dart';
import 'package:life_boost_bd/app/widgets/common/custom_toast.dart';

import '../../../../core/helper/helper.dart';
import '../../../auth/profile_view/controllers/profile_view_controller.dart';

class AddBalanceController extends GetxController {
  final DepositService _depositService = DepositService();

  final amountController = TextEditingController();
  final phoneController = TextEditingController();
  final trxController = TextEditingController();

  // ড্রপডাউনের জন্য পেমেন্ট মেথড লিস্ট
// Dropdown madhye Bangla dakhvanyasathi list badla
  final List<String> paymentMethods = ['বিকাশ', 'নগদ', 'রকেট'];

  // কুইক অ্যামাউন্ট লিস্ট (৭০ থেকে ১০০০)
  final List<double> quickAmounts = [
    70, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000,1200,1500
  ];

  var selectedMethod = ''.obs;
  var isLoading = false.obs;
  var inputAmount = 0.0.obs; // সিলেক্টেড অ্যামাউন্ট ট্র্যাক করার জন্য

  // বাটনে ক্লিক করলে পরিমাণ সিলেক্ট করার ফাংশন
  void selectQuickAmount(double amount) {
    inputAmount.value = amount;
    amountController.text = amount.toInt().toString();
  }

  // মেথড পরিবর্তন করার ফাংশন (ড্রপডাউন থেকে কল হবে)
  void setMethod(String? method) {
    if (method != null) {
      selectedMethod.value = method;
    }
  }

  void depositBalance() async {
    // ১. খালি ফিল্ড ভ্যালিডেশন
    if (selectedMethod.value.isEmpty) {
      AppToast.show("দয়া করে একটি পেমেন্ট মেথড সিলেক্ট করুন", isError: true);
      return;
    }





    if (phoneController.text.isEmpty) {
      AppToast.show(
        "ফোন নাম্বার লিখুন",
        isError: true,
      );
      return;
    }

    // ২. মোবাইল নম্বর ১১ ডিজিট ভ্যালিডেশন
    if (phoneController.text.trim().length != 11) {
      AppToast.show("দয়া করে সঠিক ১১ ডিজিটের মোবাইল নম্বর দিন", isError: true);
      return;
    }

    if (amountController.text.isEmpty) {
      AppToast.show(
        "টাকার পরিমাণ লিখুন",
        isError: true,
      );
      return;
    }

    if (trxController.text.isEmpty) {
      AppToast.show(
        "ট্রানজেকশন আইডি লিখুন",
        isError: true,
      );
      return;
    }



    // ৩. সর্বনিম্ন অ্যামাউন্ট ভ্যালিডেশন
    double amount = double.tryParse(amountController.text) ?? 0;
    if (amount < 70) {
      AppToast.show("সর্বনিম্ন ডিপোজিট ৭০ টাকা", isError: true);
      return;
    }

    try {
      isLoading.value = true;
      final response = await _depositService.sendDepositRequest(
        amount: amountController.text.trim(),
        method: selectedMethod.value,
        senderNumber: phoneController.text.trim(),
        transactionId: trxController.text.trim(),
      );

      if (response['status'] == true) {
        Get.back();
        final ProfileViewController profileController = Get.find();
        profileController.fetchUserProfile();

        showCustomDialog(
          title: "সফল!",
          message: response['message'] ??  "ডিপোজিট রিকোয়েস্ট সফল হয়েছে।",
        );

        amountController.clear();
        phoneController.clear();
        trxController.clear();
        selectedMethod.value = '';
        inputAmount.value = 0.0;
      } else {
        showCustomDialog(
          isError: true,
          title: "সফল!",
          message: response['message'] ??  "ডিপোজিট রিকোয়েস্ট ব্যর্থ হয়েছে",
        );
      }
    } catch (e) {
      AppToast.show("সার্ভারের সাথে সংযোগ করা সম্ভব হচ্ছে না", isError: true);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    amountController.dispose();
    phoneController.dispose();
    trxController.dispose();
    super.onClose();
  }
}