import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import 'package:life_boost_bd/app/widgets/common/custom_button.dart';
import 'package:life_boost_bd/app/widgets/common/custom_text_field.dart';

import '../controllers/reset_password_controller.dart';

class ResetPasswordView extends GetView<ResetPasswordController> {
  const ResetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        title: const Text(
          'পাসওয়ার্ড রিসেট',
        ),
        centerTitle: true,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const SizedBox(height: 20),

            /// Top Icon
            Container(
              height: 110,
              width: 110,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.lock_reset_rounded,
                size: 55,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 30),

            /// Title
            const Text(
              'নতুন পাসওয়ার্ড দিন',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            /// Subtitle
            Text(
              'একটি শক্তিশালী পাসওয়ার্ড ব্যবহার করে আপনার অ্যাকাউন্ট নিরাপদ রাখুন',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade700,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 40),

            /// Card Design
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 14,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),

              child: Column(
                children: [

                  /// Password Field
                  Obx(
                        () => CustomTextField(
                      title: "নতুন পাসওয়ার্ড",
                      hintText: "কমপক্ষে ৬ অক্ষর",
                      isPassword: !controller.isNewVisible.value,
                      controller: controller.passwordController,

                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.isNewVisible.value
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),

                        onPressed: () =>
                            controller.isNewVisible.toggle(),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  /// Confirm Password
                  Obx(
                        () => CustomTextField(
                      title: "পাসওয়ার্ড নিশ্চিত করুন",
                      hintText: "পুনরায় পাসওয়ার্ড লিখুন",
                      isPassword: !controller.isNewVisible.value,
                      controller: controller.confirmPasswordController,

                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.isNewVisible.value
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),

                        onPressed: () =>
                            controller.isNewVisible.toggle(),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// Button
                  Obx(
                        () => CustomButton(
                      isLoading: controller.isLoading.value,
                      onPressed: () {
                        controller.resetPassword();
                      },
                      text: 'সম্পন্ন',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// Bottom Text
            Text(
              'পাসওয়ার্ডটি কাউকে শেয়ার করবেন না',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}