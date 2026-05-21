import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../widgets/common/custom_button.dart';
import '../../../../widgets/common/custom_dropdown_field.dart';
import '../../../../widgets/common/custom_text_field.dart';
import '../controllers/customize_uddokta_controller.dart';

class CustomizeUddoktaView extends GetView<CustomizeUddoktaController> {
  const CustomizeUddoktaView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CustomizeUddoktaController());

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        physics: const BouncingScrollPhysics(),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "“সর্বনিম্ন 250 টাকা। মোট টাকার পরিমাণ কাস্টমাইজ করে লিখে সম্পূর্ণ পেমেন্ট করুন। এটি আপনার ডিপোজিট ব্যালেন্স থেকে কাটা হবে। ১০ টাকা সার্ভিস চার্জ যুক্ত হবে।",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red),
              ),
              const SizedBox(height: 10),

              const Text(
                "নিচের তথ্যগুলো সঠিক ভাবে পূরণ করুন",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              CustomTextField(
                title: "আপনার নাম",
                hintText: "পুরো নাম লিখুন",
                controller: controller.nameController,
                validator: (v) => controller.validateName(v!),
              ),
              const SizedBox(height: 15),

              CustomTextField(
                title: "মোবাইল নাম্বার",
                hintText: "০১৭XXXXXXXX",
                controller: controller.phoneController,
                keyboardType: TextInputType.phone,
                validator: (v) => controller.validatePhone(v!),
              ),
              const SizedBox(height: 15),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Obx(
                          () => CustomDropdownField(
                        title: "জেলা",
                        hint: "জেলা",
                        value: controller.selectedDistrict.value.isEmpty ? null : controller.selectedDistrict.value,
                        items: controller.locationData.keys.toList(),
                        onChanged: (v) => controller.onDistrictChange(v),
                        validator: (v) => controller.validateField(v, "জেলা"),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Obx(
                          () => CustomDropdownField(
                        title: "উপজেলা",
                        hint: "উপজেলা",
                        disabledHint: "আগে জেলা নিন",
                        isEnabled: controller.selectedDistrict.value.isNotEmpty,
                        value: controller.selectedUpazila.value.isEmpty ? null : controller.selectedUpazila.value,
                        items: controller.selectedDistrict.value.isEmpty
                            ? []
                            : controller.locationData[controller.selectedDistrict.value]!,
                        onChanged: (v) => controller.onUpazilaChange(v),
                        validator: (v) => controller.validateField(v, "উপজেলা"),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),

              CustomTextField(
                title: "সম্পূর্ণ ডেলিভারি ঠিকানা",
                hintText: "গ্রাম/রোড, বাসা নম্বর লিখুন",
                maxLines: 3,
                controller: controller.addressController,
                validator: (v) => controller.validateField(v, "ঠিকানা"),
              ),
              const SizedBox(height: 15),

              CustomTextField(
                title: "আপনার কী কী লাগবে লিখুন",
                hintText: "উদাহরণ:\n• কলম তৈরির কাঁচামাল\n• ডিটারজেন্ট পাউডার\n• মোমবাতি তৈরির কাঁচামাল\n• প্যাকেজিং সামগ্রী",
                maxLines: 5,
                controller: controller.orderController, // এখানে ফিক্স করে orderController বসানো হয়েছে
                validator: (v) => controller.validateField(v, "প্রয়োজনীয় তথ্য"),
              ),
              const SizedBox(height: 15),

              CustomTextField(
                title: "অতিরিক্ত কোনো নির্দেশ থাকলে লিখুন",
                hintText: "অতিরিক্ত কোনো নির্দেশ থাকলে লিখুন",
                controller: controller.instructionController,
              ),
              const SizedBox(height: 20),

              CustomTextField(
                title: "কাস্টমাইজ করে পেমেন্ট করুন।",
                hintText: "সর্বনিম্ন 250 টাকা। মোট টাকার পরিমাণ কাস্টমাইজ করে লিখে সম্পূর্ণ পেমেন্ট করুন। এটি আপনার ডিপোজিট ব্যালেন্স থেকে কেটে নেওয়া হবে।",
                controller: controller.deliveryChargeController,
                keyboardType: TextInputType.number,
                helperText: "সর্বনিম্ন পেমেন্ট 250 টাকা",
                validator: (v) => controller.validateDelivery(v!),
                suffixIcon: const Padding(
                  padding: EdgeInsets.all(15.0),
                  child: Text(
                    "৳",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.withOpacity(0.1), // .withValues অবচলিট হলে withOpacity সেফ অপশন
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.delivery_dining, color: AppColors.primary),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text("সারা বাংলাদেশে হোম ডেলিভারি সুবিধা রয়েছে।"),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              Obx(
                    () => CustomButton(
                  isLoading: controller.isLoading.value,
                  text: "অর্ডার সম্পন্ন করুন",
                  onPressed: ()async {
                    SharedPreferences prefs = await SharedPreferences.getInstance();
                    String? token = prefs.getString('token');
                    controller.submitOrder(token!);
                  },
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}