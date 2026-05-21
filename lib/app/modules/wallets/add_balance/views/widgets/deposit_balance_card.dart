import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:life_boost_bd/app/modules/auth/profile_view/controllers/profile_view_controller.dart';

import '../../../../../core/theme/app_colors.dart';

class DepositBalanceCard extends GetView<ProfileViewController> {
  const DepositBalanceCard({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(ProfileViewController());
    controller.fetchUserProfile();
    return Obx(() {

      final balance = double.tryParse(
          controller.userData['deposit_balance'].toString()
      ) ?? 0.0;

      return RefreshIndicator(
        onRefresh: () async {
          await controller.fetchUserProfile();
        },
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.all(15),
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primary, Color(0xFF6366F1)],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              const Text(
                "বর্তমান ভাউচার ব্যালেন্স",
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),

              const SizedBox(height: 10),
              Text(
                "৳ ${balance % 1 == 0 ? balance.toInt() : balance.toStringAsFixed(2)}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}