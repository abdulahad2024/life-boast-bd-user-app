import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/config/app_config.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import 'package:life_boost_bd/app/data/model/service_model.dart';
import 'package:life_boost_bd/app/modules/auth/profile/controllers/profile_controller.dart';
import 'package:life_boost_bd/app/modules/auth/profile_view/controllers/profile_view_controller.dart';
import 'package:life_boost_bd/app/routes/app_pages.dart';

import '../../../../../../../gen/assets.gen.dart';
import '../../../../../../core/helper/community_helper.dart';
import '../../../../../../widgets/common/custom_dialog.dart';
import '../../../../../../widgets/common/custom_toast.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.put(ProfileController());

    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          DrawerProfileHeader(),

          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                const DrawerSectionHeader(title: "অ্যাকাউন্ট"),
                CustomDrawerItem(
                  icon: Icons.assignment_outlined, // অর্ডার হিস্টোরি
                  title: "অর্ডার হিস্টোরি",
                  color: Colors.teal,
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),

                CustomDrawerItem(
                  icon: Icons.monetization_on_outlined,
                  title: "উইথড্র হিস্টোরি",
                  color: Colors.orange,
                  onTap: () {
                    Navigator.pop(context);
                    Get.toNamed(Routes.WITHDRAW_HISTORY);
                  },
                ),

                CustomDrawerItem(
                  icon: Icons.receipt_long_outlined,
                  title: "ডিপোজিট হিস্টোরি",
                  color: Colors.deepPurple,
                  onTap: () {
                    Navigator.pop(context);
                    Get.toNamed(Routes.DEPOSIT_HISTORY);
                  },
                ),


                const Divider(
                  height: 20,
                  thickness: 1,
                  indent: 20,
                  endIndent: 20,
                ),

                const DrawerSectionHeader(title: "সাপোর্ট"),
                CustomDrawerItem(
                  icon: Icons.support_agent_outlined,
                  title: "হেল্প সেন্টার",
                  color: Colors.blue,
                  onTap: () {
                    Navigator.pop(context);
                    Get.toNamed(Routes.SUPPORT);
                  },
                ),
                CustomDrawerItem(
                  icon: Icons.send_rounded, // টেলিগ্রাম গ্রুপ
                  title: "টেলিগ্রাম গ্রুপ",
                  color: Colors.lightBlue,
                  onTap: () {
                    Navigator.pop(context);
                    CommunityHelper.openTelegram();
                  },
                ),
                CustomDrawerItem(
                  icon: Icons.facebook_outlined,
                  title: "ফেসবুক গ্রুপ",
                  color: Colors.indigo,
                  onTap: () {
                    Navigator.pop(context);
                    CommunityHelper.openFacebook();
                  },
                ),

                const Divider(
                  height: 20,
                  thickness: 1,
                  indent: 20,
                  endIndent: 20,
                ),

                const DrawerSectionHeader(title: "গুরুত্বপূর্ণ লিংকঃ"),
                CustomDrawerItem(
                  icon: Icons.language_outlined,
                  title: "ওয়েবসাইট",
                  color: Colors.blueAccent,
                  onTap: () {
                    Navigator.pop(context);
                    DialogHelper.showComingSoonDialog(context);
                  },
                ),
                CustomDrawerItem(
                  icon: Icons.security_outlined,
                  title: "প্রাইভেসি পলিসি",
                  color: Colors.green,
                  onTap: () {
                    Navigator.pop(context);
                    DialogHelper.showComingSoonDialog(context);
                  },
                ),
                CustomDrawerItem(
                  icon: Icons.info_outline, // আমাদের সম্পর্কে
                  title: "আমাদের সম্পর্কে",
                  color: Colors.blueGrey,
                  onTap: () {
                    Navigator.pop(context);
                    DialogHelper.showComingSoonDialog(context);
                  },
                ),
                CustomDrawerItem(
                  icon: Icons.gavel_outlined, // নীতিমালা
                  title: "নীতিমালা",
                  color: Colors.brown,
                  onTap: () {
                    Navigator.pop(context);
                    DialogHelper.showComingSoonDialog(context);
                  },
                ),
                CustomDrawerItem(
                  icon: Icons.assignment_return_outlined, // রিটার্ন ও রিফান্ড
                  title: "রিটার্ন ও রিফান্ড",
                  color: Colors.deepPurple,
                  onTap: () {
                    Navigator.pop(context);
                    DialogHelper.showComingSoonDialog(context);
                  },
                ),
                CustomDrawerItem(
                  icon: Icons.star_outline_rounded, // রেটিং এবং রিভিউ
                  title: "রেটিং এবং রিভিউ",
                  color: Colors.amber,
                  onTap: () {
                    Navigator.pop(context);
                    DialogHelper.showComingSoonDialog(context);
                  },
                ),

                const Divider(
                  height: 20,
                  thickness: 1,
                  indent: 20,
                  endIndent: 20,
                ),

                // --- ভাষা ও লগ আউট ---
                const DrawerSectionHeader(title: "ভাষা"),
                CustomDrawerItem(
                  icon: Icons.translate_outlined,
                  title: "English",
                  color: Colors.orange,
                  onTap: () {
                    Navigator.pop(context);
                    DialogHelper.showComingSoonDialog(context);
                  },
                ),

                const DrawerSectionHeader(title: "লগ আউট"),
                CustomDrawerItem(
                  icon: Icons.power_settings_new_rounded,
                  title: "লগ আউট",
                  color: Colors.red,
                  onTap: () {
                    Navigator.pop(context);
                    AppDialog.showConfirmDialog(
                      title: "লগআউট নিশ্চিত করুন",
                      middleText: "আপনি কি নিশ্চিতভাবে লগআউট করতে চান?",
                      confirmText: "লগআউট",
                      cancelText: "বাতিল",
                      confirmColor: AppColors.error,
                      onConfirm: controller.logout,
                    );
                  },
                ),

                const SizedBox(height: 10),
                Center(
                  child: Text(
                    "ভার্সনঃ ${AppConfig.appVersion}",
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),

          SizedBox(height: 100),
        ],
      ),
    );
  }
}

class DrawerProfileHeader extends StatelessWidget {
  const DrawerProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileViewController profileViewController = Get.put(
      ProfileViewController(),
    );

    return Obx(() {
      final user = profileViewController.userData;

      final String name = user['name']?.toString() ?? "User";
      final String image = user['profile_image']?.toString() ?? "";
      final String referCode = user['refer_code']?.toString() ?? "N/A";

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.only(
          top: 55,
          bottom: 25,
          left: 20,
          right: 20,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.primary.withOpacity(0.85)],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.25),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),

        child: Column(
          children: [
            /// PROFILE IMAGE
            Stack(
              children: [
                /// OUTER GLOW
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.35),
                      width: 2,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,

                    child: ClipOval(
                      child: image.isNotEmpty
                          ? Image.network(
                              image,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,

                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  Assets.images.avatar.path,
                                  fit: BoxFit.cover,
                                  width: 90,
                                  height: 90,
                                );
                              },

                              loadingBuilder:
                                  (context, child, loadingProgress) {
                                    if (loadingProgress == null) {
                                      return child;
                                    }

                                    return const Center(
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: AppColors.primary,
                                      ),
                                    );
                                  },
                            )
                          : Image.asset(
                              Assets.images.avatar.path,
                              fit: BoxFit.cover,
                              width: 80,
                              height: 80,
                            ),
                    ),
                  ),
                ),

                Positioned(
                  bottom: 6,
                  right: 6,
                  child: Container(
                    height: 16,
                    width: 16,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    name,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),


              ],
            ),

            const SizedBox(height: 10),

            InkWell(
              borderRadius: BorderRadius.circular(30),

              onTap: () async {
                await Clipboard.setData(ClipboardData(text: referCode));

                AppToast.show("রেফার কোড কপি করা হয়েছে");
              },

              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),

                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),

                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    const SizedBox(width: 8),

                    const Text(
                      "রেফার/অ্যাফিলিয়েট কোড:",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                    ),

                    const SizedBox(width: 6),

                    Text(
                      referCode,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        letterSpacing: 0.5,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Icon(
                      Icons.copy_rounded,
                      color: Colors.white.withOpacity(0.9),
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),

          ],
        ),
      );
    });
  }
}

class DrawerSectionHeader extends StatelessWidget {
  final String title;

  const DrawerSectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      color: Colors.grey[100],
      width: double.infinity,
      child: Text(
        title,
        style: TextStyle(
          color: Colors.grey[600],
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class CustomDrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;

  const CustomDrawerItem({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 14,
        color: Colors.grey,
      ),
      onTap: onTap,
    );
  }
}
