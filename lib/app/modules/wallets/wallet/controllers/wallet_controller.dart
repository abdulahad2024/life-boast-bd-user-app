import 'package:get/get.dart';
import 'dart:async';
import 'package:life_boost_bd/app/routes/app_pages.dart';

class WalletController extends GetxController {
  var balance = 130.0.obs;

  var todayIncome = 20.0.obs;
  var yesterdayIncome = 15.0.obs;
  var weekIncome = 80.0.obs;
  var monthIncome = 200.0.obs;
  var totalIncome = 500.0.obs;

  var currentTime = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _startClock();
  }

  void _startClock() {
      currentTime.value = DateTime.now().toString();
  }

  void addBalance() {
   Get.toNamed(Routes.ADD_BALANCE);
  }

  void withdrawBalance() {
    Get.toNamed(Routes.WITHDRAW);
  }
  void goToHistory() {
    Get.snackbar("History", "Transaction history coming soon");
  }
}