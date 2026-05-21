import 'package:get/get.dart';
import 'package:life_boost_bd/app/data/services/deposit_service.dart';

class DepositHistoryController extends GetxController {
  final DepositService _depositService = DepositService();

  var isLoading = true.obs;
  var depositList = [].obs;

  @override
  void onInit() {
    super.onInit();
    fetchDepositHistory();
  }

  // এপিআই থেকে ডাটা নিয়ে আসা
  Future<void> fetchDepositHistory() async {
    try {
      isLoading.value = true;
      final response = await _depositService.getDepositHistory();

      if (response['status'] == true) {
        depositList.value = response['data'];
      }
    } catch (e) {
      print("Error fetching deposit history: $e");
    } finally {
      isLoading.value = false;
    }
  }
}