import 'package:get_storage/get_storage.dart';

class ProfileStorageService {
  final GetStorage _box = GetStorage();
  static const String _profileKey = 'user_profile_data';

  // ১. ডাটা সেভ করার মেথড
  Future<void> saveProfile(Map<String, dynamic> data) async {
    await _box.write(_profileKey, data);
  }

  // ২. ডাটা রিড/গেট করার মেথড
  Map<String, dynamic>? getProfile() {
    return _box.read<Map<String, dynamic>>(_profileKey);
  }

  // ৩. ডাটা আছে কি না চেক করার মেথড
  bool hasProfile() {
    return _box.hasData(_profileKey);
  }

  // ৪. লগআউটের সময় ডাটা মুছে ফেলার মেথড
  Future<void> clearProfile() async {
    await _box.remove(_profileKey);
  }
}