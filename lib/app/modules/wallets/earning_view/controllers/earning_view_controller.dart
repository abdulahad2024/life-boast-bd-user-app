import 'package:get/get.dart';
import 'package:life_boost_bd/app/data/model/earning_history_model.dart';
import 'package:life_boost_bd/app/data/services/earning_history_service.dart';
import 'package:shared_preferences/shared_preferences.dart'; // SharedPreferences ইম্পোর্ট করা হলো টোকেনের জন্য

class EarningViewController extends GetxController {
  final EarningHistoryService _service = EarningHistoryService();

  var isLoading = true.obs;
  var totalSelectedEarnings = 0.0.obs;
  var earningList = <EarningHistoryModel>[].obs;

  String pageTitle = "ইনকাম ইতিহাস";
  String filterType = "total";

  @override
  void onInit() {
    if (Get.arguments != null) {
      pageTitle = Get.arguments['title'] ?? "ইনকাম ইতিহাস";
      filterType = Get.arguments['type'] ?? "total";
    }
    getHistory();
    super.onInit();
  }

  Future<void> getHistory() async {
    try {

      isLoading(true);

      SharedPreferences sharedPreferences =
      await SharedPreferences.getInstance();

      String userToken =
          sharedPreferences.getString('token') ?? '';

      if (userToken.isEmpty) {

        Get.snackbar(
          'ত্রুটি',
          'ইউজার সেশন পাওয়া যায়নি',
        );

        return;
      }

      var response = await _service.fetchIncomeSummary(
        userToken,
        filterType,
      );

      print("API Response: $response");

      if (response != null &&
          response['status'] == true) {

        /// Income Summary
        Map<String, dynamic> summary =
            response['data'] ?? {};

        switch (filterType) {

          case 'today':
            totalSelectedEarnings.value =
                double.tryParse(
                  summary['today_income'].toString(),
                ) ?? 0.0;
            break;

          case 'yesterday':
            totalSelectedEarnings.value =
                double.tryParse(
                  summary['yesterday_income'].toString(),
                ) ?? 0.0;
            break;

          case 'week':
            totalSelectedEarnings.value =
                double.tryParse(
                  summary['week_income'].toString(),
                ) ?? 0.0;
            break;

          case 'month':
            totalSelectedEarnings.value =
                double.tryParse(
                  summary['month_income'].toString(),
                ) ?? 0.0;
            break;

          default:
            totalSelectedEarnings.value =
                double.tryParse(
                  summary['total_income'].toString(),
                ) ?? 0.0;
        }

        /// Earning History
        var list =
            response['earning_history'] as List? ?? [];

        earningList.value = list
            .map(
              (e) => EarningHistoryModel.fromJson(e),
        )
            .toList();

        print("History Count: ${earningList.length}");

      } else {

        Get.snackbar(
          'দুঃখিত',
          'ইনকাম ইতিহাস লোড করা যায়নি',
        );
      }

    } catch (e) {

      print("Error: $e");

      Get.snackbar(
        'ভুল হয়েছে',
        'সার্ভারের সাথে যোগাযোগ করা যাচ্ছে না',
      );

    } finally {

      isLoading(false);
    }
  }


}