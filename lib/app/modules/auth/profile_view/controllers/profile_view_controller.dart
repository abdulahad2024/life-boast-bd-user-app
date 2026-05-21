import 'package:get/get.dart';
import 'package:life_boost_bd/app/data/services/auth_service.dart';

import '../../../../data/local_storage/profile_storage_service.dart';

class ProfileViewController extends GetxController {
  final AuthService _authService = AuthService();
  final ProfileStorageService _storageService = ProfileStorageService(); // লোকাল সার্ভিস কল করা হলো

  var isLoading = false.obs;
  var userData = {}.obs;

  @override
  void onInit() {
    super.onInit();
    loadLocalProfile(); // ১. রান হওয়ামাত্রই আলাদা ক্লাস থেকে লোকাল ডাটা আনবে
    fetchUserProfile(); // ২. ব্যাকগ্রাউন্ডে সার্ভার থেকে ডাটা আপডেট করবে
  }

  // আলাদা ক্লাস থেকে লোকাল ডাটা রিড করা
  void loadLocalProfile() {
    final localData = _storageService.getProfile();
    if (localData != null) {
      userData.value = localData;
    }
  }

  // সার্ভার কল
  Future<void> fetchUserProfile() async {
    try {
      if (userData.isEmpty) {
        isLoading.value = true;
      }

      final response = await _authService.getProfile();

      if (response['status'] == true) {
        final freshData = response['data'] as Map<String, dynamic>;

        userData.value = freshData; // স্টেট আপডেট
        await _storageService.saveProfile(freshData); // আলাদা ক্লাসের মাধ্যমে লোকাল ক্যাশ সেভ
      }
    } catch (e) {
      print("Profile Fetch Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}