import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import 'package:life_boost_bd/app/core/theme/app_spacing.dart';
import 'package:life_boost_bd/app/core/theme/app_text_styles.dart';
import 'package:life_boost_bd/app/routes/app_pages.dart';
import 'package:life_boost_bd/app/widgets/common/custom_button.dart';
import 'package:life_boost_bd/app/widgets/common/custom_radio_button.dart';
import 'package:life_boost_bd/app/widgets/common/custom_text_field.dart';
import 'package:life_boost_bd/gen/assets.gen.dart';
import 'package:lottie/lottie.dart';
import '../controllers/signup_controller.dart';

class SignupView extends GetView<SignupController> {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        children: [
          const SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [


                IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.1),
                    shape: const CircleBorder(),
                  ),
                ),



                const SizedBox(width: 10),
                Text(
                  "অ্যাকাউন্ট তৈরি করুন",
                  style: AppTextStyles.subHeading.copyWith(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 30),


          Center(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(15)),
              ),

              child: Image.asset(
                Assets.icons.logo.path,
                height: 150,
              ),
            ),
          ),

          const SizedBox(height: 30),

          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.only(left: 25, right: 25, top: 30),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTextField(
                        title: "নাম",
                        hintText: "আপনার নাম লিখুন",
                        controller: controller.nameController,
                        validator: (v) => controller.validateName(v!),
                      ),
                      SizedBox(height: AppSpacing.md),

                      CustomTextField(
                        title: "মোবাইল নাম্বার",
                        hintText: "আপনার মোবাইল নাম্বার লিখুন",
                        controller: controller.phoneController,
                        keyboardType: TextInputType.phone,
                        validator: (v) => controller.validatePhone(v!),
                      ),
                      SizedBox(height: AppSpacing.md),

                      CustomTextField(
                        title: "জিমেইল",
                        hintText: "আপনার জিমেইল লিখুন",
                        controller: controller.emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) => controller.validateEmail(v!),
                      ),
                      SizedBox(height: AppSpacing.md),

                      CustomTextField(
                        title: "সম্পূর্ণ ঠিকানা",
                        hintText: "আপনার ঠিকানা লিখুন",
                        controller: controller.addressController,
                        validator: (v) => controller.validateAddress(v!),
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
                      SizedBox(height: AppSpacing.md),

                      Obx(
                        () => CustomTextField(
                          title: "পাসওয়ার্ড",
                          hintText: "আপনার পাসওয়ার্ড লিখুন",
                          isPassword: !controller.isPasswordVisible.value,
                          controller: controller.passwordController,
                          validator: (v) => controller.validatePassword(v!),
                          suffixIcon: IconButton(
                            icon: Icon(
                              controller.isPasswordVisible.value
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: Colors.grey,
                            ),
                            onPressed: () =>
                                controller.togglePasswordVisibility(),
                          ),
                        ),
                      ),




                      SizedBox(height: AppSpacing.md),

                      CustomTextField(
                        title: "অ্যাফিলিয়েট কোড",
                        hintText: "অ্যাফিলিয়েট কোড লিখুন",
                        controller: controller.affiliateController,
                        validator: (v) => controller.validateAffiliateCode(v!),
                      ),

                      SizedBox(height: AppSpacing.lg),

                      Obx(
                        () => CustomButton(
                          isLoading: controller.isLoading.value,
                          text: "রেজিস্টার",
                          onPressed: () => controller.signup(),
                        ),
                      ),

                      const SizedBox(height: 15),

                      CustomButton(
                        text: "অ্যাকাউন্ট ইতিমধ্যে আছে? লগইন",
                        onPressed: () {
                          Get.offAllNamed(Routes.LOGIN);
                        },
                      ),

                      const SizedBox(height: 60),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
