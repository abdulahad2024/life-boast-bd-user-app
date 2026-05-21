import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/theme/app_spacing.dart';
import 'package:life_boost_bd/app/widgets/common/custom_button.dart';
import 'package:life_boost_bd/app/widgets/common/custom_radio_button.dart';
import 'package:life_boost_bd/app/widgets/common/custom_text_field.dart';
import 'package:life_boost_bd/gen/assets.gen.dart';

import '../controllers/edit_profile_controller.dart';

class EditProfileView extends GetView<EditProfileController> {
  const EditProfileView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('প্রোফাইল আপডেট'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Obx(() {
                  ImageProvider provider;
                  if (controller.selectedImage.value != null) {
                    provider = FileImage(controller.selectedImage.value!);
                  }
                  else if (Get.arguments != null && Get.arguments['profile_image'] != null) {
                    provider = NetworkImage(Get.arguments['profile_image']);
                  }
                  else {
                    provider = AssetImage(Assets.images.avatar.path);
                  }

                  return Center(
                    child: GestureDetector(
                      onTap: () => controller.pickImage(),
                      child: Stack(
                        children: [
                          Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.blue.withOpacity(0.3), width: 2),
                              image: DecorationImage(
                                image: provider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          // ক্যামেরা আইকন ব্যাজ
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              height: 30,
                              width: 30,
                              decoration: const BoxDecoration(
                                color: Colors.blue,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.camera_alt,
                                size: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                SizedBox(height: AppSpacing.lg),

                CustomTextField(
                  title: "নাম",
                  hintText: "আপনার নাম লিখুন",
                  controller: controller.nameController,
                ),
                SizedBox(height: AppSpacing.md),

                CustomTextField(
                  title: "মোবাইল নাম্বার",
                  hintText: "আপনার মোবাইল নাম্বার লিখুন",
                  readOnly: true,
                  controller: controller.phoneController,
                  keyboardType: TextInputType.phone,
                ),
                SizedBox(height: AppSpacing.md),

                CustomTextField(
                  title: "জিমেইল",
                  hintText: "আপনার জিমেইল লিখুন",
                  readOnly: true,
                  controller: controller.emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: AppSpacing.md),

                CustomTextField(
                  title: "সম্পূর্ণ ঠিকানা",
                  hintText: "আপনার ঠিকানা লিখুন",
                  controller: controller.addressController,
                ),
                SizedBox(height: AppSpacing.md),

                CustomTextField(
                  title: "দেশ",
                  hintText: "বাংলাদেশ",
                  readOnly: true,
                  controller: controller.countryController,
                ),
                SizedBox(height: AppSpacing.md),

                const Text(
                  "লিঙ্গ",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Obx(
                      () => Row(
                    children: [
                      CustomRadio(
                        title: "পুরুষ",
                        value: "Male",
                        groupValue: controller.selectedGender.value,
                        onChanged: (value) =>
                            controller.updateGender(value),
                      ),
                      const SizedBox(width: 10),
                      CustomRadio(
                        title: "মহিলা",
                        value: "Female",
                        groupValue: controller.selectedGender.value,
                        onChanged: (value) =>
                            controller.updateGender(value),
                      ),
                      const SizedBox(width: 10),
                      CustomRadio(
                        title: "অন্যান্য",
                        value: "Other",
                        groupValue: controller.selectedGender.value,
                        onChanged: (value) =>
                            controller.updateGender(value),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: AppSpacing.lg),

                // বাটন আপডেট
                Obx(() => CustomButton(
                  isLoading: controller.isLoading.value,
                  text: "প্রোফাইল আপডেট",
                  onPressed: () => controller.updateProfile(), // ব্র্যাকেট দিতে ভুলবেন না
                )),
                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
