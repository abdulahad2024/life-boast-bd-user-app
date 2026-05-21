import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/widgets/common/custom_button.dart';
import 'package:life_boost_bd/app/widgets/common/custom_dropdown_field.dart';
import '../controllers/uddokta_apply_controller.dart';
import 'package:life_boost_bd/app/widgets/common/custom_text_field.dart';

class UddoktaApplyView extends GetView<UddoktaApplyController> {
  const UddoktaApplyView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UddoktaApplyController());
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        physics: const BouncingScrollPhysics(),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              _buildSectionHeader("ব্যক্তিগত ছবি"),
              Center(
                child: Obx(() => _buildImagePlaceholder(
                  image: controller.passportImage.value,
                  onTap: () => controller.pickImage('passport'),
                  height: 120,
                  width: 120,
                  label: "পাসপোর্ট সাইজ ছবি (১ কপি)",
                  isCircle: false,
                )),
              ),
              const SizedBox(height: 25),

              CustomTextField(
                hintText: "আপনার নাম",
                title: 'নাম',
                controller: controller.nameController,
                validator: (v) => controller.validateField(v, "নাম"),
              ),
              const SizedBox(height: 12),

              CustomTextField(
                title: 'নাম্বার',
                hintText: "মোবাইল নাম্বার",
                controller: controller.phoneController,
                keyboardType: TextInputType.phone,
                validator: (v) {
                  if (v == null || v.isEmpty) return "মোবাইল নম্বর লিখুন";
                  if (v.length < 11) return "সঠিক মোবাইল নম্বর দিন";
                  return null;
                },
              ),
              const SizedBox(height: 12),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Obx(() => CustomDropdownField(
                      title: "জেলা",
                      hint: "জেলা",
                      value: controller.selectedDistrict.value.isEmpty
                          ? null
                          : controller.selectedDistrict.value,
                      items: controller.locationData.keys.toList(),
                      onChanged: (v) => controller.onDistrictChange(v),
                      validator: (v) => controller.validateField(v, "জেলা"),
                    )),
                  ),
                  const SizedBox(width: 12),

                  Expanded(
                    child: Obx(() => CustomDropdownField(
                      title: "উপজেলা",
                      hint: "উপজেলা",
                      disabledHint: "আগে জেলা বেছে নিন",
                      isEnabled: controller.selectedDistrict.value.isNotEmpty,
                      value: controller.selectedUpazila.value.isEmpty
                          ? null
                          : controller.selectedUpazila.value,
                      items: controller.selectedDistrict.value.isEmpty
                          ? []
                          : controller.locationData[
                      controller.selectedDistrict.value]!,
                      onChanged: (v) => controller.onUpazilaChange(v),
                      validator: (v) => controller.validateField(v, "উপজেলা"),
                    )),
                  ),
                ],
              ),



              const SizedBox(height: 12),

              CustomTextField(
                title: 'ঠিকানা',
                hintText: "সম্পূর্ণ ডেলিভারি ঠিকানা",
                maxLines: 2,
                controller: controller.addressController,
                validator: (v) => controller.validateField(v, "ঠিকানা"),
              ),
              const SizedBox(height: 12),

              CustomTextField(
                title: 'অতিরিক্ত নির্দেশ',
                hintText: "অতিরিক্ত নির্দেশ (যদি থাকে)",
                controller: controller.instructionController,
              ),
              const SizedBox(height: 25),

              _buildSectionHeader("পরিচয়পত্র (NID / জন্ম নিবন্ধন)"),
              Row(
                children: [
                  Expanded(
                    child: Obx(() => _buildImagePlaceholder(
                      image: controller.nidFrontImage.value,
                      onTap: () => controller.pickImage('nid_front'),
                      height: 110,
                      width: double.infinity,
                      label: "সামনের অংশ",
                    )),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Obx(() => _buildImagePlaceholder(
                      image: controller.nidBackImage.value,
                      onTap: () => controller.pickImage('nid_back'),
                      height: 110,
                      width: double.infinity,
                      label: "পেছনের অংশ",
                    )),
                  ),
                ],
              ),

              const SizedBox(height: 30),
              _buildFeeSection(),
              const SizedBox(height: 30),

              Obx(() => CustomButton(
                text: 'আবেদন জমা দিন',
                isLoading: controller.isLoading.value,
                onPressed: controller.isLoading.value
                    ? null
                    : () => controller.submitApplication(),
              )),

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 4),
      child: Text(
        title,
        style: const TextStyle(
            fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blueGrey),
      ),
    );
  }

  Widget _buildImagePlaceholder({
    File? image,
    required VoidCallback onTap,
    required double height,
    required double width,
    required String label,
    bool isCircle = false,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: height,
            width: width,
            decoration: BoxDecoration(
              color: Colors.yellow.shade50,
              shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
              borderRadius: isCircle ? null : BorderRadius.circular(12),
              border: Border.all(color: Colors.red.shade200, width: 1),
            ),
            child: image != null
                ? ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.file(image, fit: BoxFit.cover),
            )
                : Center(
              child: Opacity(
                opacity: 0.3,
                child: Icon(Icons.camera_alt,
                    size: 30, color: Colors.grey.shade700),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(label,
            style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildFeeSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.red.shade100),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.account_balance_wallet_outlined,
                  color: Colors.red.shade700),
              const SizedBox(width: 8),
              const Text("আবেদন ফি",
                  style: TextStyle(
                      color: Colors.red,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 4),
          const Text("৳1200 (নন-রিফান্ডেবল)",
              style: TextStyle(
                  color: Colors.black87,
                  fontSize: 16,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}