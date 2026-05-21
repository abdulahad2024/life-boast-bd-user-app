import 'package:get/get.dart';
import 'package:life_boost_bd/app/data/model/earning_history_model.dart';
import 'package:life_boost_bd/app/data/services/earning_history_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EarningHistoryController extends GetxController {
  final EarningHistoryService _service = EarningHistoryService();

  var isLoading = true.obs;
  var totalReferEarnings = 0.0.obs; // এটিই স্ক্রিনে ডাইনামিক টোটাল দেখাবে
  var earningList = <EarningHistoryModel>[].obs;

  // ডাইনামিক টাইটেল এবং ফিল্টার টাইপ ভ্যারিয়েবল
  String pageTitle = "ইনকাম ইতিহাস";
  String filterType = "total"; // ডিফল্ট 'total' হিসেবে থাকবে যদি কোনো আর্গুমেন্ট না আসে

  @override
  void onInit() {
    // ১. আগের স্ক্রিন বা ড্যাশবোর্ড থেকে পাঠানো arguments রিসিভ করা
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
      print("=== [getHistory] প্রসেস শুরু হয়েছে ===");
      print("ফিল্টার টাইপ (Filter Type): $filterType");

      // ২. SharedPreferences থেকে সফলভাবে টোকেন আনা
      SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
      String userToken = sharedPreferences.getString('token') ?? '';

      if (userToken.isEmpty) {
        print("❌ [getHistory Error]: SharedPreferences-এ কোনো টোকেন পাওয়া যায়নি!");
        Get.snackbar('ত্রুটি', 'ইউজার সেশন পাওয়া যায়নি। দয়া করে আবার লগইন করুন।');
        return;
      }

      print(" টোকেন সফলভাবে পাওয়া গেছে (Token Loaded)");

      // ৩. সার্ভিসে টোকেনের সাথে ফিল্টার টাইপ পাস করা হলো
      print(" এপিআই কল করা হচ্ছে... ইউআরএল প্যারামিটার: type=$filterType");
      var response = await _service.fetchIncomeHistory(userToken, filterType);

      print(" এপিআই থেকে রেসপন্স এসেছে (API Response Received)");
      print("রেসপন্স ডাটা (Raw Response): $response");

      if (response != null && response['status'] == true) {
        // ফিক্স: 'total_earnings' এর বদলে ব্যাকএন্ডের 'total_refer_earnings' কি ব্যবহার করা হয়েছে।
        // সেফটি: double.tryParse ব্যবহার করা হয়েছে যাতে null বা ভুল ফরম্যাট আসলেও ০.০ ডিফল্ট সেট হয়।
        String rawEarnings = response['total_refer_earnings']?.toString() ?? '0';
        totalReferEarnings.value = double.tryParse(rawEarnings) ?? 0.0;

        print(" মোট ইনকাম সেট হয়েছে (Total Earnings): ${totalReferEarnings.value}");

        var list = response['data'] as List;
        earningList.value = list.map((e) => EarningHistoryModel.fromJson(e)).toList();
        print(" লিস্ট মডেল ম্যাপিং সম্পন্ন হয়েছে। মোট ডাটা সংখ্যা: ${earningList.length} টি");
      } else {
        print(" [getHistory Failed]: এপিআই স্ট্যাটাস false অথবা রেসপন্স null এসেছে!");
        Get.snackbar('দুঃখিত', 'ইনকাম ইতিহাস লোড করা যায়নি');
      }
    } catch (e, stacktrace) {
      // এখানে stacktrace-ও প্রিন্ট করা হয়েছে যাতে কোন লাইনে ভুল হয়েছে তা সুনির্দিষ্টভাবে বোঝা যায়
      print("❌ [getHistory Exception Error]: $e");
      print("❌ [Stacktrace]: $stacktrace");
      Get.snackbar('ভুল হয়েছে', 'সার্ভারের সাথে যোগাযোগ করা যাচ্ছে না');
    } finally {
      isLoading(false);
      print("=== [getHistory] প্রসেস শেষ হয়েছে ===");
    }
  }
}