import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:life_boost_bd/app/routes/app_pages.dart';

class SplashController extends GetxController {
  var scale = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    startAnimation();
    checkLoginStatus(); // এখানে নেভিগেট করার বদলে স্ট্যাটাস চেক হবে
  }

  void startAnimation() async {
    await Future.delayed(const Duration(milliseconds: 300));
    scale.value = 1.0;
  }

  void checkLoginStatus() async {
    // ৪ সেকেন্ড অপেক্ষা করবে স্প্ল্যাশ স্ক্রিন দেখানোর জন্য
    await Future.delayed(const Duration(seconds: 4));

    // SharedPreferences থেকে টোকেন চেক করা
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    if (token != null && token.isNotEmpty) {
      Get.offAllNamed(Routes.HOME);
    } else {
      Get.offAllNamed(Routes.LOGIN);
    }
  }





}