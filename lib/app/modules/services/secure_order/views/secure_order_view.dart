import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import 'package:life_boost_bd/app/widgets/common/custom_button.dart';
import 'package:life_boost_bd/app/widgets/common/custom_dropdown_field.dart';
import 'package:life_boost_bd/app/widgets/common/custom_text_field.dart';
import '../controllers/secure_order_controller.dart';

class SecureOrderView extends GetView<SecureOrderController> {
  const SecureOrderView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SecureOrderController());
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
                "“ডেলিভারি চার্জের সাথে ১০ টাকা সার্ভিস চার্জ যুক্ত হবে। সর্বনিম্ন ডেলিভারি চার্জ ৬০ টাকা।” ✅",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.red),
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

              CustomTextField(
                title: "যাঁর কাছ থেকে অর্ডার করছেন তাঁর",
                hintText: "মোবাইল নম্বর দিন",
                controller: controller.orderController,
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
                        value: controller.selectedDistrict.value,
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
                        value: controller.selectedUpazila.value,
                        items: controller.selectedDistrict.value.isEmpty
                            ? []
                            : controller.locationData[controller
                                  .selectedDistrict
                                  .value]!,
                        onChanged: (v) => controller.onUpazilaChange(v),
                        validator: (v) => controller.validateField(v, "উপজেলা"),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),

              const SizedBox(height: 10),

              Obx(
                () => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "প্রোডাক্টের স্ক্রিনশট (একাধিক দিতে পারেন)",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 10),
                    if (controller.selectedImages.isNotEmpty)
                      SizedBox(
                        height: 100,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: controller.selectedImages.length + 1,
                          itemBuilder: (context, index) {
                            if (index == controller.selectedImages.length) {
                              return GestureDetector(
                                onTap: () => controller.pickImages(),
                                child: Container(
                                  width: 100,
                                  margin: const EdgeInsets.only(right: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.add_a_photo,
                                    color: Colors.grey,
                                  ),
                                ),
                              );
                            }

                            return Stack(
                              children: [
                                Container(
                                  width: 100,
                                  margin: const EdgeInsets.only(right: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    image: DecorationImage(
                                      image: FileImage(
                                        controller.selectedImages[index],
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 5,
                                  right: 15,
                                  child: GestureDetector(
                                    onTap: () => controller.removeImage(index),
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: const BoxDecoration(
                                        color: Colors.red,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.close,
                                        size: 14,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      )
                    else
                      GestureDetector(
                        onTap: () => controller.pickImages(),
                        child: Container(
                          width: double.infinity,
                          height: 120,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.grey.shade300,
                              style: BorderStyle.solid,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_photo_alternate_outlined,
                                size: 40,
                                color: Colors.grey.shade600,
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                "গ্যালারি থেকে ফটো আপলোড করুন",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              CustomTextField(
                title: "সম্পূর্ণ ডেলিভারি ঠিকানা",
                hintText: "গ্রাম/রোড, বাসা নম্বর লিখুন",
                maxLines: 3,
                controller: controller.addressController,
                validator: (v) => controller.validateField(v, "ঠিকানা"),
              ),
              const SizedBox(height: 15),

              CustomTextField(
                title: "অতিরিক্ত কোনো নির্দেশ থাকলে লিখুন",
                hintText: "প্রোডাক্ট কালার, সাইজ ইত্যাদি লিখুন",
                controller: controller.instructionController,
              ),

              const SizedBox(height: 20),

              CustomTextField(
                title: "ডেলিভারি চার্জ",
                hintText: "60",
                controller: controller.deliveryChargeController,
                keyboardType: TextInputType.number,
                helperText: "সর্বনিম্ন ডেলিভারি চার্জ 60 টাকা",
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
                  color: Colors.deepPurple.withValues(alpha: 0.1),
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
                  onPressed: () => controller.submitOrder(),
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
