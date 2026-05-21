import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import 'package:life_boost_bd/app/widgets/common/custom_button.dart';
import 'package:life_boost_bd/app/widgets/common/custom_text_field.dart';

import '../controllers/send_otp_controller.dart';

class SendOtpView extends GetView<SendOtpController> {
  const SendOtpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        title: const Text(
          'ওটিপি পাঠান',
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 30),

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
              'পাসওয়ার্ড ভুলে গেছেন?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            /// Subtitle
            Text(
              'আপনার অ্যাকাউন্ট পুনরুদ্ধারের জন্য নিচে আপনার জিমেইল অ্যাড্রেস লিখুন। আমরা একটি OTP কোড পাঠাবো।',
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
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),

              child: Column(
                children: [

                  CustomTextField(
                    title: "জিমেইল",
                    hintText: "আপনার জিমেইল লিখুন",
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 25),

                  Obx(
                        () => CustomButton(
                      isLoading: controller.isLoading.value,
                      onPressed: () {
                        controller.forgotPassword();
                      },
                      text: 'ওটিপি পাঠান',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// Bottom Text
            Text(
              'OTP কোড আপনার ইমেইলে পাঠানো হবে',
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