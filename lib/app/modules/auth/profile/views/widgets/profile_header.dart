import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import 'package:life_boost_bd/app/modules/auth/profile_view/controllers/profile_view_controller.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../../gen/assets.gen.dart';
import '../../../../../routes/app_pages.dart';

class BuildProfileCard extends GetView<ProfileViewController> {
  const BuildProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(() {
      // 🚀 ফিক্স ১: লোকাল ডাটা নেই এবং সার্ভার থেকে প্রথমবার লোড হচ্ছে - তখন শিমার দেখাবে
      if (controller.isLoading.value && controller.userData.isEmpty) {
        return _buildShimmerLoading(isDark);
      }

      // সেফটি গার্ড: ডাটা যদি কোনো কারণে খালি থাকে
      if (controller.userData.isEmpty) {
        return const SizedBox.shrink();
      }

      var user = controller.userData;

      // 🚀 ফিক্স ২: RefreshIndicator এরর এড়াতে এবং কার্ডের ডিজাইন পারফেক্ট রাখতে
      // এটাকে সরাসরি InkWell দিয়ে র‍্যাপ করা হলো (প্রোফাইল পেজে এমনিতেও মেইন RefreshIndicator থাকে)
      return InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Get.toNamed(Routes.PROFILE_VIEW, arguments: user);
        },
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: isDark ? Colors.grey[900] : Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDark ? 0.2 : 0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              // প্রোফাইল ইমেজ
              Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark ? Colors.grey[800] : Colors.grey[200],
                ),
                child: ClipOval(
                  child: (user['profile_image'] != null &&
                      user['profile_image'].toString().isNotEmpty)
                      ? Image.network(
                    user['profile_image'],
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset(Assets.images.avatar.path);
                    },
                  )
                      : Image.asset(Assets.images.avatar.path),
                ),
              ),

              const SizedBox(width: 15),

              // ইউজার ইনফো টেক্সট
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user['name'] ?? "ইউজার নেম",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: user['is_verified'] == true
                            ? Colors.green.withOpacity(0.1)
                            : Colors.orange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            user['is_verified'] == true
                                ? Icons.verified
                                : Icons.hourglass_top,
                            size: 16,
                            color: user['is_verified'] == true
                                ? Colors.green
                                : Colors.orange,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            user['is_verified'] == true
                                ? "ভেরিফাইড"
                                : "আন ভেরিফাইড",
                            style: TextStyle(
                              fontSize: 13,
                              color: user['is_verified'] == true
                                  ? Colors.green
                                  : Colors.orange,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  // 🚀 ফিক্স ৩: সেফ শিমার লোডিং উইজেট (Layout-safe)
  Widget _buildShimmerLoading(bool isDark) {
    return Shimmer.fromColors(
      baseColor: isDark ? Colors.grey[800]! : Colors.grey[300]!,
      highlightColor: isDark ? Colors.grey[700]! : Colors.grey[100]!,
      child: Container(
        padding: const EdgeInsets.all(15),
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            const CircleAvatar(radius: 35, backgroundColor: Colors.white),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 120, height: 16, color: Colors.white),
                  const SizedBox(height: 10),
                  Container(width: 80, height: 12, color: Colors.white),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}