import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/config/app_config.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../widgets/common/custom_serach_bar.dart';
import '../controllers/my_network_controller.dart';

class MyNetworkView extends GetView<MyNetworkController> {
  const MyNetworkView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F6FA),
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          title: const Text('নেটওয়ার্ক ড্যাশবোর্ড', style: TextStyle(color: Colors.white)),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(text: "সকল"),
              Tab(text: "প্রো ইউজার"),
              Tab(text: "আন ভেরিফাই"),
            ],
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: CustomSearchBar(
                hintText: "নাম বা রেফার কোড দিয়ে খুঁজুন...",
                onChanged: (value) => controller.filterSearch(value),
              ),
            ),

            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                return TabBarView(
                  children: [
                    _buildReferralList(controller.filteredAll),
                    _buildReferralList(controller.filteredVerified),
                    _buildReferralList(controller.filteredUnverified),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReferralList(RxList referrals) {
    if (referrals.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.group_off_rounded, size: 60, color: Colors.grey.shade400),
            const SizedBox(height: 10),
            const Text("কোনো মেম্বার পাওয়া যায়নি",
                style: TextStyle(color: Colors.grey, fontSize: 16)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      itemCount: referrals.length,
      itemBuilder: (context, index) {
        final user = referrals[index];
        bool isVerified = user['is_verified'] == true || user['is_verified'] == 1;
        String referCode = user['refer_code'] ?? "N/A";

        return Container(
          margin: const EdgeInsets.only(bottom: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 20,
                offset: const Offset(0, 10),
              )
            ],
            border: Border.all(color: Colors.grey.shade100),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Stack(
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isVerified ? Colors.blue.shade100 : Colors.orange.shade100,
                          width: 2,
                        ),
                      ),
                      child: CircleAvatar(
                        backgroundColor: Colors.grey.shade50,
                        backgroundImage: user['profile_image'] != null
                            ? NetworkImage(
                          user['profile_image'].toString().startsWith('http')
                              ? user['profile_image']
                              : "${AppConfig.apiBaseUrl}/${user['profile_image']}",
                        )
                            : null,
                        child: user['profile_image'] == null
                            ? ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: Image.asset(Assets.images.avatar.path, fit: BoxFit.cover),
                        )
                            : null,
                      ),
                    ),
                    // ছোট ভেরিফাইড ব্যাজ ইমেজের উপরে
                    if (isVerified)
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                          child: const Icon(Icons.verified, color: Colors.blue, size: 18),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 15),

                // তথ্য সেকশন
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user['name'] ?? "অজানা ইউজার",
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user['phone'] ?? "",
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                      ),
                      const SizedBox(height: 6),
                      // রেফার কোড ব্যাজ ডিজাইন
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color:  AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.qr_code_2_rounded, size: 14, color:  AppColors.primary),
                            const SizedBox(width: 5),
                            Text(
                              "কোড: $referCode",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color:  AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // স্ট্যাটাস এবং অ্যাকশন
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: isVerified ?  AppColors.primary.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        isVerified ? "প্রো" : "ফ্রি",
                        style: TextStyle(
                          color: isVerified ? AppColors.primary: Colors.orange,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }}