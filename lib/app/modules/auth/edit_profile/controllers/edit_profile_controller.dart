import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:life_boost_bd/app/data/services/auth_service.dart';
import 'package:life_boost_bd/app/modules/auth/profile_view/controllers/profile_view_controller.dart';
import 'package:life_boost_bd/app/widgets/common/custom_toast.dart';

class EditProfileController extends GetxController {
  final AuthService _authService = AuthService();
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final addressController = TextEditingController();
  final countryController = TextEditingController();

  var selectedGender = "Male".obs;
  var isLoading = false.obs;

  var selectedImage = Rx<File?>(null);
  final ImagePicker _picker = ImagePicker();

  final ProfileViewController _profileViewController = Get.put(ProfileViewController());

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  void loadUserData() {
    if (Get.arguments != null) {
      var userData = Get.arguments;
      nameController.text = userData['name'] ?? "";
      phoneController.text = userData['phone'] ?? "";
      emailController.text = userData['email'] ?? "";
      addressController.text = userData['address'] ?? "";
      countryController.text = userData['country'] ?? "Bangladesh";
      selectedGender.value = userData['gender'] ?? "Male";
    }
  }

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 50);
    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }

  void updateGender(String? value) {
    if (value != null) selectedGender.value = value;
  }

  Future<void> updateProfile() async {
    if (!formKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      final response = await _authService.updateProfile(
        name: nameController.text.trim(),
        address: addressController.text.trim(),
        gender: selectedGender.value,
        image: selectedImage.value,
      );

      if (response['status'] == true) {
        Get.back();
        AppToast.show("প্রোফাইল সফলভাবে আপডেট হয়েছে");
        _profileViewController.fetchUserProfile();
      } else {
        AppToast.show(response['message'] ?? "আপডেট ব্যর্থ হয়েছে", isError: true);
      }
    } catch (e) {
      AppToast.show("Error: $e", isError: true);
    } finally {
      isLoading.value = false;
    }
  }

}