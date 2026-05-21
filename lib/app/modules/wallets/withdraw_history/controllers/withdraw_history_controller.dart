import 'package:get/get.dart';
import 'package:life_boost_bd/app/data/services/withdraw_service.dart';

class WithdrawHistoryController extends GetxController {

  final WithdrawService _withdrawService = WithdrawService();

  var isLoading = true.obs;
  var withdrawList = [].obs;

  @override
  void onInit() {
    super.onInit();
    fetchWithdrawHistory();
  }

  Future<void> fetchWithdrawHistory() async {
    try {
      isLoading.value = true;
      final response = await _withdrawService.getWithdrawHistory();

      if (response['status'] == true) {
        withdrawList.value = response['data'];
      } else {
        print("Failed to load: ${response['message']}");
      }
    } catch (e) {
      print("Error fetching history: $e");
    } finally {
      isLoading.value = false;
    }
  }
}