import 'package:flutter/material.dart' show Colors, TextStyle, FontWeight;
import 'package:get/get.dart';
import 'package:life_boost_bd/app/data/services/auth_service.dart';
import 'package:life_boost_bd/app/modules/auth/profile_view/controllers/profile_view_controller.dart';
import 'package:life_boost_bd/app/routes/app_pages.dart';
import 'package:life_boost_bd/app/widgets/common/custom_dialog.dart';
import 'package:life_boost_bd/app/widgets/common/custom_toast.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileController extends GetxController {


  /// Logout Function
  Future<void> logout() async {
    try {
      print("===== Logout Started =====");

      SharedPreferences prefs = await SharedPreferences.getInstance();

      await prefs.remove('token');

      print("Token Removed Successfully");

      // চাইলে সব data clear করতে পারো
      await prefs.clear();

      print("All Local Data Cleared");

      // Login page এ redirect
      Get.offAllNamed(Routes.LOGIN);

      print("Redirected to Login Page");

    } catch (e) {
      print("Logout Error: $e");
    }
  }


  final AuthService _authService = AuthService();
  var isLoading = false.obs;

  /// Delete Account Function
  Future<void> deleteUserAccount() async {


    // AppDialog.showConfirmDialog(
    //   title: "অ্যাকাউন্ট ডিলিট!",
    //   middleText: "আপনি কি নিশ্চিত যে অ্যাকাউন্টটি চিরতরে মুছে ফেলতে চান? এটি আর ফিরে পাওয়া যাবে না।",
    //   confirmText: "ডিলিট করুন",
    //   confirmColor: Colors.red,
    //   onConfirm: () async {
    //     try {
    //       isLoading.value = true;
    //
    //       final response = await _authService.deleteAccount();
    //
    //       if (response['status'] == true) {
    //         SharedPreferences prefs = await SharedPreferences.getInstance();
    //         await prefs.clear();
    //
    //         AppToast.show(response['message'] ?? "অ্যাকাউন্ট মুছে ফেলা হয়েছে");
    //         Get.offAllNamed(Routes.LOGIN);
    //       } else {
    //         AppToast.show(response['message'] ?? "ব্যর্থ হয়েছে", isError: true);
    //       }
    //     } catch (e) {
    //       AppToast.show("Error: $e", isError: true);
    //     } finally {
    //       isLoading.value = false;
    //     }
    //   },
    // );
  }

}
