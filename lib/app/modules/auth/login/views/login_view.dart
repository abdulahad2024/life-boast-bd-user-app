import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/config/app_config.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import 'package:life_boost_bd/app/core/theme/app_spacing.dart';
import 'package:life_boost_bd/app/core/theme/app_text_styles.dart';
import 'package:life_boost_bd/app/core/theme/app_theme.dart';
import 'package:life_boost_bd/app/routes/app_pages.dart';
import 'package:life_boost_bd/app/widgets/common/custom_button.dart';
import 'package:life_boost_bd/app/widgets/common/custom_text_field.dart';
import 'package:life_boost_bd/gen/assets.gen.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    AppTheme.setLightStyle();

    return Scaffold(
      backgroundColor: AppColors.primary,

      body: Column(
        children: [
          const SizedBox(height: 50),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),

            child: Row(
              children: [

                const SizedBox(width: 10),

                Text(
                  "আসসালামু আলাইকুম\n"
                      "লাইফ বুস্ট বিডিতে আপনাকে স্বাগতম!",

                  style: AppTextStyles.subHeading.copyWith(
                    color: Colors.white,
                    height: 1.5,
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

              padding: const EdgeInsets.only(
                left: 25,
                right: 25,
                top: 30,
              ),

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
                        title: "মোবাইল নাম্বার",
                        hintText: "আপনার মোবাইল নাম্বার লিখুন",
                        keyboardType: TextInputType.phone,
                        validator: (value) =>
                            controller.validatePhone(value),
                        controller: controller.phoneController,
                      ),

                      SizedBox(height: AppSpacing.md),

                      CustomTextField(
                        title: "পাসওয়ার্ড",
                        hintText: "আপনার পাসওয়ার্ড লিখুন",
                        keyboardType: TextInputType.text,
                        isPassword: true,
                        validator: (value) =>
                            controller.validatePassword(value),
                        controller: controller.passwordController,
                      ),

                      Align(
                        alignment: Alignment.centerRight,

                        child: TextButton(
                          onPressed: () {
                            Get.toNamed(Routes.SEND_OTP);
                          },

                          child: const Text(
                            "পাসওয়ার্ড ভুলে গেছেন?",
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Obx(
                            () => CustomButton(
                          isLoading: controller.isLoading.value,
                          text: "লগইন",

                          onPressed: () {
                            controller.login();
                          },
                        ),
                      ),

                      SizedBox(height: AppSpacing.md),

                      CustomButton(
                        text: "একাউন্ট নেই? রেজিস্টার",

                        onPressed: () {
                          Get.toNamed(Routes.SIGNUP);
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