import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/widgets/common/custom_button.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../widgets/common/custom_otp_box.dart';
import '../controllers/verify_otp_controller.dart';

class VerifyOtpView extends GetView<VerifyOtpController> {
  const VerifyOtpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        title: const Text(
          'ওটিপি যাচাই',
        ),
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
              child: Icon(
                Icons.mark_email_read_rounded,
                size: 55,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 30),

            /// Title
            const Text(
              'ওটিপি পাঠানো হয়েছে',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            /// Subtitle
            Text(
              'আপনার ইমেইলে পাঠানো ৪ সংখ্যার OTP কোডটি নিচে লিখুন',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade700,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 40),

            /// OTP Card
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

                  /// OTP Boxes
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomOtpBox(
                        context: context,
                        controller: controller.c1,
                        first: true,
                        last: false,
                      ),

                      CustomOtpBox(
                        context: context,
                        controller: controller.c2,
                        first: false,
                        last: false,
                      ),

                      CustomOtpBox(
                        context: context,
                        controller: controller.c3,
                        first: false,
                        last: false,
                      ),

                      CustomOtpBox(
                        context: context,
                        controller: controller.c4,
                        first: false,
                        last: true,
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  /// Resend Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      const Text(
                        "কোন কোড পাননি? ",
                        style: TextStyle(fontSize: 14),
                      ),

                      Obx(
                            () => GestureDetector(
                          onTap: controller.isResendAvailable.value
                              ? () {
                            controller.startTimer();
                            controller.resendOtp();
                          }
                              : null,

                          child: Text(
                            controller.isResendAvailable.value
                                ? "পুনরায় কোড পাঠান"
                                : "${controller.timerText} পরে আবার পাঠান",

                            style: TextStyle(
                              color: controller.isResendAvailable.value
                                  ? AppColors.primary
                                  : Colors.red,

                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  /// Button
                  Obx(
                        () => CustomButton(
                      isLoading: controller.isLoading.value,
                      onPressed: () {
                        controller.verifyOtp();
                      },
                      text: 'পরবর্তী',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// Bottom Text
            Text(
              'OTP কোডটি কয়েক মিনিটের মধ্যে মেয়াদ শেষ হবে',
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