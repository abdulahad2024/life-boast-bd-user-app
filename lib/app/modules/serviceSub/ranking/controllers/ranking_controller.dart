import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/config/api_url.dart';
import 'package:life_boost_bd/app/data/services/ranking_services.dart';

class RankingController extends GetxController {
  var rankings = [].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    getLeaderboard();
    super.onInit();
  }

  void getLeaderboard() async {
    try {
      isLoading(true);
      print("API কল শুরু হচ্ছে: ${ApiUrl.leaderboard}"); // API কল শুরুর প্রিন্ট

      var data = await RankingServices.fetchLeaderboard(ApiUrl.leaderboard);

      if (data != null) {
        print("API থেকে ডাটা পাওয়া গেছে!");
        print("মোট ডাটা সংখ্যা: ${data.length}");
        print("প্রথম ডাটা স্যাম্পল: ${data.isNotEmpty ? data[0] : 'কোন ডাটা নেই'}"); // ডাটার ফরম্যাট দেখার জন্য

        rankings.assignAll(data);
      } else {
        print("API থেকে কোন ডাটা আসেনি (Null এসেছে)।");
      }
    } catch (e) {
      print("Error ধরা পড়েছে: $e"); // কোন এরর হলে এখানে দেখাবে
    } finally {
      isLoading(false);
      print("লোডিং শেষ। বর্তমান rankings লিস্ট সাইজ: ${rankings.length}");
    }
  }




}