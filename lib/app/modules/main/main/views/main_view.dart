import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:life_boost_bd/app/core/config/app_config.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import 'package:life_boost_bd/app/data/model/service_model.dart';
import 'package:life_boost_bd/app/modules/auth/profile_view/controllers/profile_view_controller.dart';
import 'package:life_boost_bd/app/modules/main/main/views/widgets/appbar/app_drawer.dart';
import 'package:life_boost_bd/app/modules/main/main/views/widgets/community.dart';
import 'package:life_boost_bd/app/widgets/common/custom_button.dart';
import 'package:life_boost_bd/app/widgets/common/custom_dialog.dart';
import 'package:life_boost_bd/gen/assets.gen.dart';

import '../controllers/main_controller.dart';

class MainView extends GetView<MainController> {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      drawer: const AppDrawer(),
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: true,
        title: Text(
          AppConfig.appName,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(Iconsax.notification, color: Colors.white),
                onPressed: () {
                  DialogHelper.showComingSoonDialog(context);
                },
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0,vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [


              Container(
                  height: 140,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      image: DecorationImage(image: AssetImage(Assets.images.banner.path), fit: BoxFit.cover))
              ),


              const SizedBox(height: 15),

              Obx(() {
                // কন্ট্রোলার আগেই পুট করা থাকলে শুধু Find করলেই হয়, তবে সেফটির জন্য এটি ঠিক আছে
                final profileCtrl = Get.put(ProfileViewController());

                // ডাটা লোড হচ্ছে কি না তা চেক করা ভালো
                if (profileCtrl.userData.isEmpty) {
                  return const SizedBox.shrink();
                }

                // ভেরিফিকেশন স্ট্যাটাস চেক (এটি ০, ১ বা ট্রু/ফলস যাই হোক হ্যান্ডেল করবে)
                final dynamic status = profileCtrl.userData['is_verified'];
                final bool isVerified = (status == 1 || status == true || status == "1");

                print("Verification Status: $isVerified");

                // যদি ভেরিফাইড না হয় (isVerified == false), তবে কার্ডটি দেখাবে
                if (!isVerified) {
                  return Column(
                    children: [
                      const PremiumUpgradeCard(),
                      const SizedBox(height: 15),
                    ],
                  );
                }

                // ভেরিফাইড হয়ে গেলে (isVerified == true), স্ক্রিন থেকে কার্ডটি চলে যাবে
                return const SizedBox.shrink();
              }),




              const SizedBox(height: 15),
              const Community(),
              const SizedBox(height: 15),
              const Text(
                "আমাদের কাজ ও সার্ভিসসমূহ",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.8,
                ),
                itemCount: getServiceList(context).length,
                itemBuilder: (context, index) {
                  final item = getServiceList(context)[index];

                  return InkWell(
                    onTap: item.onTap,
                    borderRadius: BorderRadius.circular(10),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: Image.asset(
                            item.icon,
                            height: 40,
                            width: 40,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),    );
  }





}


class PremiumUpgradeCard extends StatelessWidget {
  const PremiumUpgradeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          isScrollControlled: true,
          builder: (context) => const PremiumBottomSheet(),
        );
      },
      child: Container(
        height: 80, // একটি নির্দিষ্ট হাইট দিলে কার্ডটি দেখতে গোছানো লাগে
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primary,
              AppColors.primary.withValues(alpha: 0.9),
              const Color(0xFF6366F1), // স্লাইটলি ডিফারেন্ট শেড প্রো লুকের জন্য
            ],
          ),
        ),
        child: Stack( // ব্যাকগ্রাউন্ড ডিজাইন অ্যাড করার জন্য
          children: [
            // ব্যাকগ্রাউন্ডের হালকা সার্কেল ডিজাইন
            Positioned(
              right: -20,
              top: -20,
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white.withValues(alpha: 0.1),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  // আইকন সেকশন (Glassmorphism Effect)
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.star, // আরও আধুনিক আইকন
                        color: AppColors.primary,
                        size: 25,
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),

                  // টেক্সট সেকশন
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'লাইফ বুস্ট প্রো অ্যাক্টিভেশন',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                        Text(
                          'এক্সক্লুসিভ ফিচার আনলক করুন',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // অ্যাকশন বাটন বা অ্যারো
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}



class PremiumBottomSheet extends GetView<MainController> {


  const PremiumBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final MainController controller = Get.put(MainController());

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(35),
          topRight: Radius.circular(35),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag Handle
          Container(
            width: 45,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 25),

          // Header Section
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                const Icon(Icons.rocket_launch_rounded, size: 45, color: AppColors.primary),
                const SizedBox(height: 10),
                const Text(
                  'লাইফ বুস্ট প্রো অ্যাক্টিভেশন',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'অ্যাক্টিভেশন ফি মাত্র ৳৫০০',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          // Features List in a Grid or List
          Column(
            children: [
              _buildFeatureItem(Icons.check_circle_rounded, 'সকল প্রজেক্ট অ্যাক্সেস'),
              _buildFeatureItem(Icons.support_agent_rounded, '২৪/৭ স্পেশাল সাপোর্ট'),
              _buildFeatureItem(Icons.task_alt_rounded, 'আনলিমিটেড টাস্ক সুবিধা'),
              _buildFeatureItem(Icons.groups_rounded, 'টিম ও রেফারেল বোনাস'),
              _buildFeatureItem(Icons.model_training_rounded, 'এক্সক্লুসিভ লাইভ ট্রেনিং'),
            ],
          ),

          const SizedBox(height: 30),

          // Action Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Get.back();
                controller.activeAccount();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 5,
                shadowColor: AppColors.primary.withOpacity(0.4),
              ),
              child: const Text(
                'এখনই অ্যাক্টিভেশন করুন',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200, width: 1),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}