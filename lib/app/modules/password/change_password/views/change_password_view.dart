import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:life_boost_bd/app/widgets/common/custom_button.dart';

import '../../../../widgets/common/custom_text_field.dart';
import '../controllers/change_password_controller.dart';

class ChangePasswordView extends GetView<ChangePasswordController> {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('পাসওয়ার্ড পরিবর্তন'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Obx(() => CustomTextField(
              title: "বর্তমান পাসওয়ার্ড",
              hintText: "বর্তমান পাসওয়ার্ড দিন",
              isPassword: !controller.isOldVisible.value,
              controller: controller.oldPasswordController,
              suffixIcon: IconButton(
                icon: Icon(controller.isOldVisible.value ? Icons.visibility : Icons.visibility_off),
                onPressed: () => controller.isOldVisible.toggle(),
              ),
            )),

            const SizedBox(height: 15),

            Obx(() => CustomTextField(
              title: "নতুন পাসওয়ার্ড",
              hintText: "কমপক্ষে ৬ অক্ষর",
              isPassword: !controller.isNewVisible.value,
              controller: controller.newPasswordController,
              suffixIcon: IconButton(
                icon: Icon(controller.isNewVisible.value ? Icons.visibility : Icons.visibility_off),
                onPressed: () => controller.isNewVisible.toggle(),
              ),
            )),

            const SizedBox(height: 15),

            CustomTextField(
              title: "নতুন পাসওয়ার্ড নিশ্চিত করুন",
              hintText: "আবার লিখুন",
              isPassword: true,
              controller: controller.confirmPasswordController,
            ),

            const SizedBox(height: 30),

            Obx(() => CustomButton(
              isLoading: controller.isLoading.value,
              text: "পাসওয়ার্ড আপডেট করুন",
              onPressed: () => controller.changePassword(),
            )),
          ],
        ),
      ),
    );
  }
}