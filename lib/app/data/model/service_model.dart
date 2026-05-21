import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import 'package:life_boost_bd/app/routes/app_pages.dart';
import 'package:life_boost_bd/gen/assets.gen.dart';

class ServiceModel {
  final String title;
  final String icon;
  final VoidCallback onTap;

  ServiceModel({required this.title, required this.icon, required this.onTap});
}

List<ServiceModel> getServiceList(BuildContext context) {
  return [


    ServiceModel(
      title: "সুরক্ষিত অর্ডার",
      icon: Assets.icons.order.path,
      onTap: () {
       Get.toNamed(Routes.TWO_SECURE_ORDER);
      },
    ),

    ServiceModel(
      title: "ডিজিটাল সার্ভিস",
      icon: Assets.icons.digitalServices.path,
      onTap: () {
        Get.toNamed(Routes.DIGITAL_SERVICES);
      },
    ),

    ServiceModel(
      title: "উদ্যোক্তা জোন",
      icon: Assets.icons.innovator.path,
      onTap: () {
        Get.toNamed(Routes.UDOKKTA_ZONES);
      },
    ),


     ServiceModel(
      title: "রিচার্জ",
      icon: Assets.icons.recharge.path,
      onTap: () {
        debugPrint("রিচার্জ পেজে যাচ্ছে...");
        DialogHelper.showComingSoonDialog(context);
        },
    ),


    ServiceModel(
      title: "ড্রাইভ অফার",
      icon: Assets.icons.driveOffer.path,
      onTap: () {
        debugPrint("ড্রাইভ অফার চেক করছে...");
        DialogHelper.showComingSoonDialog(context);
        // উদাহরণ: Get.to(() => const DriveOfferPage());
      },
    ),
    ServiceModel(
      title: "রিসেলিং",
      icon: Assets.icons.reselling.path,
      onTap: () {
        debugPrint("রিসেলিং সেকশনে যাচ্ছে...");
        DialogHelper.showComingSoonDialog(context);
      },
    ),
    ServiceModel(
      title: "মাইক্রো জব",
      icon: Assets.icons.microjob.path,
      onTap: () {
        debugPrint("মাইক্রো জব লিস্ট ওপেন হচ্ছে...");
        DialogHelper.showComingSoonDialog(context);
      },
    ),

    ServiceModel(
      title: "অ্যাডস দেখুন",
      icon: Assets.icons.ads.path,
      onTap: () {
        debugPrint("মাইক্রো জব লিস্ট ওপেন হচ্ছে...");
        DialogHelper.showComingSoonDialog(context);      },
    ),

    ServiceModel(
      title: "কুইজ জব",
      icon: Assets.icons.quiz.path,
      onTap: () {
        debugPrint("মাইক্রো জব লিস্ট ওপেন হচ্ছে...");
        DialogHelper.showComingSoonDialog(context);
      },
    ),

    ServiceModel(
      title: "টাইপিং জব",
      icon: Assets.icons.typing.path,
      onTap: () {
        debugPrint("মাইক্রো জব লিস্ট ওপেন হচ্ছে...");
        DialogHelper.showComingSoonDialog(context);
      },
    ),
    ServiceModel(
      title: "ওয়েলকাম অফার",
      icon: Assets.icons.welcome.path,
      onTap: () {
        debugPrint("মাইক্রো জব লিস্ট ওপেন হচ্ছে...");
        DialogHelper.showComingSoonDialog(context);      },
    ),
    ServiceModel(
      title: "জব পোস্ট",
      icon: Assets.icons.job.path,
      onTap: () {
        debugPrint("মাইক্রো জব লিস্ট ওপেন হচ্ছে...");
        DialogHelper.showComingSoonDialog(context);
        },
    ),
    ServiceModel(
      title: "কোর্স",
      icon: Assets.icons.course.path,
      onTap: () {
        debugPrint("মাইক্রো জব লিস্ট ওপেন হচ্ছে...");
        DialogHelper.showComingSoonDialog(context);
      },
    ),ServiceModel(
      title: "ভেন্ডর অ্যাপ্লাই",
      icon: Assets.icons.vendor.path,
      onTap: () {
        debugPrint("মাইক্রো জব লিস্ট ওপেন হচ্ছে...");
        DialogHelper.showComingSoonDialog(context);
      },
    ),
    // প্রয়োজন অনুযায়ী আরও আইটেম এখানে যোগ করুন
  ];


}

class DialogHelper {
  static void showComingSoonDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20)),
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.rocket_launch_rounded,
                    size: 50,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "শীঘ্রই আসছে!",
                  style: TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  "এই সার্ভিসটি বর্তমানে উন্নয়নের কাজ চলছে। খুব শীঘ্রই এটি আপনার জন্য উন্মুক্ত করা হবে।",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.grey[600], fontSize: 14),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      "ঠিক আছে",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}