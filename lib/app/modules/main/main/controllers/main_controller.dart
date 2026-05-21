import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/helper/helper.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import 'package:life_boost_bd/app/data/services/refer_services.dart';
import 'package:life_boost_bd/app/modules/auth/profile_view/controllers/profile_view_controller.dart';
import 'package:life_boost_bd/app/widgets/common/custom_toast.dart';

class MainController extends GetxController {
  final ReferServices _referServices = ReferServices();

  var isLoading = false.obs;

  var isVerified = false.obs;
  var depositBalance = 0.0.obs;


  // ড্রয়ার ওপেন কি না তা ট্র্যাক করবে
  var isDrawerOpen = false.obs;

  void toggleDrawer() {
    isDrawerOpen.value = !isDrawerOpen.value;
  }




  Future<void> activeAccount() async {
    Get.bottomSheet(
      // Bottom Sheet এর মেইন কন্টেইনার
      Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(28),
            topRight: Radius.circular(28),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min, // কনটেন্ট অনুযায়ী হাইট নিবে
          children: [

            // উপরের ছোট হ্যান্ডেলবার (Bottom Sheet চেনার জন্য)
            Container(
              height: 4,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            const SizedBox(height: 24),

            // Top Gradient Icon
            Container(
              height: 90,
              width: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.primary,
                    AppColors.primary.withValues(alpha: 0.7),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.25),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(
                Icons.workspace_premium_rounded,
                color: Colors.white,
                size: 45,
              ),
            ),

            const SizedBox(height: 18),

            // Title
            const Text(
              "প্রো অ্যাক্টিভেশন",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "আপনার প্রো অ্যাকাউন্ট চালু করতে নিচের ফি কেটে নেওয়া হবে",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade600,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 24),

            // Price Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                vertical: 18,
                horizontal: 18,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: LinearGradient(
                  colors: [
                    Colors.green.shade50,
                    Colors.green.shade100.withValues(alpha: 0.5),
                  ],
                ),
                border: Border.all(
                  color: Colors.green.shade200,
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Text(
                      "Activation Fee",
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    "৳৫০০",
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "ডিপোজিট ব্যালেন্স থেকে কেটে নেওয়া হবে",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // Info Box
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.orange.shade100,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: Colors.orange.shade700,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "অ্যাক্টিভেশন সম্পন্ন হলে আপনার প্রো সুবিধাগুলো সাথে সাথে চালু হয়ে যাবে।",
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.5,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                      side: BorderSide(
                        color: Colors.grey.shade300,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () => Get.back(),
                    child: const Text(
                      "না, থাক",
                      style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () async {
                      Get.back();
                      await _processActivation();
                    },
                    child: const Text(
                      "অ্যাক্টিভ করুন",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
      isScrollControlled: true,
      barrierColor: Colors.black.withValues(alpha: 0.5),
    );
  }





  Future<void> _processActivation() async {
    try {
      isLoading.value = true;

      final response = await _referServices.activateAccount();

      if (response['status'] == true) {
        isVerified.value = true;

        showCustomDialog(
          title: "অভিনন্দন!",
          message: response['message'] ?? "আপনার অ্যাকাউন্ট এখন অ্যাক্টিভ।",
        );


        if (Get.isRegistered<ProfileViewController>()) {
          await Get.find<ProfileViewController>().fetchUserProfile();
        } else {
          await Get.put(ProfileViewController()).fetchUserProfile();
        }

        // ৪. সুন্দর সাকসেস ডায়ালগ দেখানো

      } else {
        // ৫. ব্যালেন্স না থাকলে বা এরর হলে
        showCustomDialog(
          title: "ব্যর্থ হয়েছে",
          message: response['message'] ?? "অ্যাক্টিভেশন সম্পন্ন হয়নি। ব্যালেন্স চেক করুন।",
          isError: true,
        );
      }
    } catch (e) {
      AppToast.show("নেটওয়ার্ক এরর: $e", isError: true);
    } finally {
      isLoading.value = false;
    }
  }}