import 'package:get/get.dart';
import '../../../../data/services/refer_service.dart';

class MyNetworkController extends GetxController {
  final ReferService _service = ReferService();

  var isLoading = true.obs;

  // মেইন ডাটা স্টোর করার জন্য
  var allReferrals = [].obs;
  var verifiedReferrals = [].obs;
  var unverifiedReferrals = [].obs;
  var summary = {}.obs;

  // সার্চের রেজাল্ট দেখানোর জন্য ফিল্টারড লিস্ট
  var filteredAll = [].obs;
  var filteredVerified = [].obs;
  var filteredUnverified = [].obs;

  @override
  void onInit() {
    super.onInit();
    fetchNetworkData();
  }

  void fetchNetworkData() async {
    try {
      isLoading(true);
      print("--- Fetching Network Data Started ---"); // শুরু হওয়ার মেসেজ

      final response = await _service.getReferralNetwork();

      print("Response Status Code: ${response.statusCode}"); // স্ট্যাটাস কোড (যেমন: 200, 404, 500)

      if (response.statusCode == 200) {
        // পুরো বডিটি প্রিন্ট করে দেখা (বড় ডাটা হলে এটি অনেক বড় হতে পারে)
        print("Response Body: ${response.body}");

        var data = response.body['data'];
        summary.value = response.body['summary'] ?? {};

        // ডাটা অ্যাসাইন করা
        allReferrals.assignAll(data['all'] ?? []);
        verifiedReferrals.assignAll(data['verified'] ?? []);
        unverifiedReferrals.assignAll(data['unverified'] ?? []);

        // কয়টি ডাটা আসলো তা প্রিন্ট করা
        print("Success: ${allReferrals.length} referrals loaded.");
        print("Verified: ${verifiedReferrals.length}, Unverified: ${unverifiedReferrals.length}");

        _resetFilteredLists();
        print("Filtered lists reset successful.");
      } else {
        // যদি ২০০ না হয় তবে কেন হলো না তা প্রিন্ট করা
        print("Error: Status ${response.statusCode} - ${response.statusText}");
      }
    } catch (e) {
      // কোনো ক্রাশ বা কোড এরর হলে এখানে দেখাবে
      print("Exception Caught in fetchNetworkData: $e");
    } finally {
      isLoading(false);
      print("--- Fetching Network Data Finished ---");
    }
  }


  void _resetFilteredLists() {
    filteredAll.assignAll(allReferrals);
    filteredVerified.assignAll(verifiedReferrals);
    filteredUnverified.assignAll(unverifiedReferrals);
  }

  // ইউনিভার্সাল সার্চ ফাংশন
  void filterSearch(String query) {
    if (query.trim().isEmpty) {
      _resetFilteredLists();
      return;
    }

    String q = query.toLowerCase().trim();

    // ম্যাপের যেকোনো ভ্যালুর মধ্যে কুয়েরি আছে কি না তা চেক করার লজিক
    bool matches(dynamic user) {
      // ইউজারের সব কলামের ভ্যালু চেক করবে
      return user.values.any((value) {
        if (value == null) return false;
        return value.toString().toLowerCase().contains(q);
      });
    }

    // ফিল্টারড লিস্ট আপডেট
    filteredAll.assignAll(allReferrals.where((u) => matches(u)).toList());
    filteredVerified.assignAll(verifiedReferrals.where((u) => matches(u)).toList());
    filteredUnverified.assignAll(unverifiedReferrals.where((u) => matches(u)).toList());
  }
}