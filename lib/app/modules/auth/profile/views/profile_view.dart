import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import 'package:life_boost_bd/app/data/model/service_model.dart';
import 'package:life_boost_bd/app/modules/auth/profile/views/widgets/profile_header.dart';
import 'package:life_boost_bd/app/modules/auth/profile_view/controllers/profile_view_controller.dart';
import 'package:life_boost_bd/app/modules/main/main/views/widgets/appbar/app_drawer.dart';
import 'package:life_boost_bd/app/routes/app_pages.dart';
import 'package:life_boost_bd/app/widgets/common/custom_dialog.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileViewController profileViewController = Get.put(ProfileViewController());
    final ProfileController controller = Get.put(ProfileController());

    var user = profileViewController.userData;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F8),
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text('প্রোফাইল'),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 600),
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 10),

                  /// 👇 অবক্স (Obx) ফেলে দিয়ে সরাসরি সেফটি কন্ডিশন দেওয়া হলো
                  BuildProfileCard(),

                  const SizedBox(height: 20),

                  /// 👇 Menu Card
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildMenuItem(
                          Iconsax.profile_circle,
                          "প্রোফাইল এডিট করুন",
                              () {
                            Get.toNamed(
                              Routes.EDIT_PROFILE,
                              arguments: user,
                            );
                          },
                        ),
                        const Divider(height: 1),

                        _buildMenuItem(Icons.people, "আমার নেটওয়ার্ক ড্যাশবোর্ড", () {
                          Get.toNamed(Routes.MY_NETWORK);
                        }),
                        const Divider(height: 1),

                        _buildMenuItem(
                          Icons.leaderboard_outlined,
                          "সেরা রেফার তালিকা",
                              () {
                            Get.toNamed(Routes.RANKING);
                          },
                        ),
                        const Divider(height: 1),

                        _buildMenuItem(
                          Icons.lock_outline,
                          "পাসওয়ার্ড পরিবর্তন করুন",
                              () {
                            Get.toNamed(Routes.CHANGE_PASSWORD);
                          },
                        ),
                        const Divider(height: 1),

                        _buildMenuItem(
                          Icons.settings_outlined,
                          "সেটিংস",
                              () {
                            DialogHelper.showComingSoonDialog(context);
                          },
                        ),
                        const Divider(height: 1),

                        _buildMenuItem(
                          Icons.help_outline,
                          "হেল্প ও সাপোর্ট",
                              () {
                            Get.toNamed(Routes.SUPPORT);
                          },
                        ),
                        const Divider(height: 1),

                        _buildMenuItem(
                          Icons.logout,
                          "লগআউট",
                              () {
                            AppDialog.showConfirmDialog(
                              title: "লগআউট নিশ্চিত করুন",
                              middleText: "আপনি কি নিশ্চিতভাবে লগআউট করতে চান?",
                              confirmText: "লগআউট",
                              cancelText: "বাতিল",
                              confirmColor: AppColors.error,
                              onConfirm: controller.logout,
                            );
                          },
                          iconColor: AppColors.error,
                        ),
                        const Divider(height: 1),

                        _buildMenuItem(
                          Icons.delete_outline,
                          "অ্যাকাউন্ট ডিলিট করুন",
                          controller.deleteUserAccount,
                          iconColor: Colors.red,
                          isLast: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(
      IconData icon,
      String title,
      VoidCallback? onTap, {
        Color iconColor = AppColors.primary,
        bool isLast = false,
      }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: iconColor.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: iconColor, size: 24),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 14,
        color: Colors.grey[400],
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
    );
  }
}