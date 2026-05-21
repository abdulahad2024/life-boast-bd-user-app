import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart' show Iconsax;
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import 'package:life_boost_bd/app/modules/auth/profile_view/controllers/profile_view_controller.dart' show ProfileViewController;
import 'package:life_boost_bd/app/modules/main/main/views/widgets/appbar/app_drawer.dart';
import 'package:life_boost_bd/app/routes/app_pages.dart';
import '../../../../data/model/service_model.dart';
import '../controllers/wallet_controller.dart';

class WalletView extends GetView<WalletController> {
  const WalletView({super.key});


  @override
  Widget build(BuildContext context) {


    final controller = Get.put(WalletController());


    return Scaffold(

      drawer: AppDrawer(),


      appBar: AppBar(
        title: const Text(
          'ইনকাম ওয়ালেট',
        ),
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(Routes.EARNING_HISTORY);
            },
            icon: const Icon(Icons.history),
          )
        ],
      ),

      body: RefreshIndicator(
        onRefresh: () async{
          ProfileViewController profileController = Get.put(ProfileViewController());
          await profileController.fetchUserProfile();
        },
        color: AppColors.primary,
        child: Obx(() => SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              BalanceCard(controller: controller),
              const SizedBox(height: 20),
              _buildIncomeSection(),
            ],
          ),
        )),
      ),

    );



  }



  Widget _buildIncomeSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _incomeTile("আজকের ইনকাম", controller.todayIncome.value, type: "today"),
          _incomeTile("গতকালের ইনকাম", controller.yesterdayIncome.value, type: "yesterday"),
          _incomeTile("৭ দিনের ইনকাম", controller.weekIncome.value, type: "week"),
          _incomeTile("৩০ দিনের ইনকাম", controller.monthIncome.value, type: "month"),
          _incomeTile("মোট ইনকাম", controller.totalIncome.value, isTotal: true, type: "total"),

          SizedBox(height: 100,),
        ],
      ),
    );
  }



  Widget _incomeTile(String title, double amount, {bool isTotal = false, required String type}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isTotal
            ? AppColors.primary.withValues(alpha: 0.08) // টোটালের জন্য প্রিমিয়াম ব্যাকগ্রাউন্ড
            : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isTotal
              ? AppColors.primary.withValues(alpha: 0.2)
              : Colors.grey.withValues(alpha: 0.08),
        ),
        boxShadow: [
          if (!isTotal) // সাধারণ কার্ডের নিচে হালকা সফট শ্যাডো
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {

          Get.toNamed(Routes.EARNING_VIEW, arguments: {
            'title': title,
            'type': type,
          });


        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          child: Row(
            children: [
              // বাম পাশের আইকন প্যানেল
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isTotal
                      ? AppColors.primary.withValues(alpha: 0.15)
                      : Colors.grey.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Iconsax.wallet,
                  color: isTotal ? AppColors.primary : Colors.grey.shade700,
                  size: 20,
                ),
              ),
              const SizedBox(width: 14),

              // টাইটেল টেক্সট
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
                    color: isTotal ? AppColors.primary : Colors.black,
                  ),
                ),
              ),

              // ডান পাশের অ্যামাউন্ট এবং অ্যারো আইকন
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Visibility(
                    visible: false,
                    child: Text(
                      "৳${amount.toStringAsFixed(2)}", // টাকা আগে শো করা স্ট্যান্ডার্ড
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Roboto', // সংখ্যার জন্য ক্লিন ফন্ট
                        color: isTotal ? AppColors.primary : Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 12,
                    color: isTotal ? AppColors.primary : Colors.grey.shade400,
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

}



class BalanceCard extends StatelessWidget {
  final dynamic controller;

  const BalanceCard({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final profileController = Get.find<ProfileViewController>();

    return Obx(() {
      final user = profileController.userData;

      final balance =
          double.tryParse(user['main_balance'].toString()) ?? 0.0;

      return Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.primaryLight],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 20,
              offset: const Offset(0, 10),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "বর্তমান ব্যালেন্স",
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),

            const SizedBox(height: 10),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Text(
                "৳ ${balance % 1 == 0 ? balance.toInt() : balance.toStringAsFixed(2)}",
                key: ValueKey(balance),
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 6),

            Text(
              controller.currentTime.value,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),

            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: _actionButton(
                    icon: Icons.add,
                    label: "টাকা যোগ করুন",
                    onTap: controller.addBalance,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _actionButton(
                    icon: Icons.arrow_downward,
                    label: "উত্তোলন করুন",
                    onTap: controller.withdrawBalance,
                  ),
                ),
              ],
            ),



          ],
        ),
      );
    });
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}