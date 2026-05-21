import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final shouldPop = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text("আপনি কি নিশ্চিত?"),
            content: const Text("আপনি কি অ্যাপ থেকে বের হয়ে যেতে চান?"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text("না"),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text("হ্যাঁ"),
              ),
            ],
          ),
        );

        if (shouldPop == true && context.mounted) {
          Navigator.of(context).pop();
        }
      },

      child: Scaffold(
        extendBody: true,
        body: Obx(() => controller.pages[controller.selectedIndex.value]),

        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Obx(() => FloatingActionButton(
          onPressed: () => controller.changeIndex(2),
          backgroundColor: Colors.white,
          elevation: 4,
          shape: const CircleBorder(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Iconsax.wallet,
                color: controller.selectedIndex.value == 2 ? AppColors.primary : Colors.grey,
                size: 30,
              ),
            ],
          ),
        )),

        bottomNavigationBar: BottomAppBar(
          shape: const CircularNotchedRectangle(),
          notchMargin: 8.0,
          clipBehavior: Clip.antiAlias,
          child: Container(
            height: 70,
            color: Colors.white,
            child: Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Iconsax.home, "হোম", 0),
                _buildNavItem(Iconsax.shopping_cart, "রিসেলিং", 1),
                const SizedBox(width: 40), // সেন্ট্রাল বাটনের জন্য গ্যাপ
                _buildNavItem(Iconsax.briefcase, "জব", 3),
                _buildNavItem(Iconsax.profile_circle, "প্রোফাইল", 4),
              ],
            )),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    bool isSelected = controller.selectedIndex.value == index;
    return InkWell(
      onTap: () => controller.changeIndex(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 30,
            color: isSelected ? AppColors.primary : Colors.grey,
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? AppColors.primary : Colors.grey,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}