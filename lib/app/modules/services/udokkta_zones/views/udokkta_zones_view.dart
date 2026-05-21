import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import 'package:life_boost_bd/app/widgets/common/custom_serach_bar.dart';
import 'package:life_boost_bd/app/widgets/common/custom_toast.dart';
import '../../../../core/helper/community_helper.dart';
import '../controllers/udokkta_zones_controller.dart';

class UdokktaZonesView extends GetView<UdokktaZonesController> {
  const UdokktaZonesView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Color> cardColors = [
      Colors.blue.shade50,
      Colors.green.shade50,
      Colors.orange.shade50,
      Colors.purple.shade50,
      Colors.pink.shade50,
      Colors.teal.shade50,
      Colors.amber.shade50,
      Colors.indigo.shade50,
      Colors.red.shade50,
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('উদ্যোক্তা জোন')),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: const EntrepreneurZoneExpandableCard(),
            ),

            CustomSearchBar(
              hintText: "মেশিন বা পণ্য খুঁজুন...",
              onChanged: (value) => controller.filterSearch(value),
            ),

            Obx(() {
              if (controller.displayedMachines.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.only(top: 80),
                  child: Center(
                    child: Column(
                      children: [
                        Icon(Icons.search_off, size: 60, color: Colors.grey),
                        SizedBox(height: 10),
                        Text(
                          "দুঃখিত, কোনো মেশিন পাওয়া যায়নি!",
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.only(top: 10, left: 12, right: 12),
                itemCount: controller.displayedMachines.length,
                itemBuilder: (context, index) {
                  final machine = controller.displayedMachines[index];

                  final Color currentColor =
                      cardColors[index % cardColors.length];

                  return Card(
                    elevation: 0.5,
                    color: currentColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: Colors.black.withValues(alpha: 0.05),
                        width: 1,
                      ),
                    ),
                    margin: const EdgeInsets.only(bottom: 10),

                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 5,
                      ),

                      leading: Container(
                        padding: const EdgeInsets.all(8),

                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(8),
                        ),

                        child: const Icon(
                          Icons.precision_manufacturing_outlined,
                          color: AppColors.primary,
                        ),
                      ),

                      title: Text(
                        machine,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),

                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: Colors.grey,
                      ),

                      onTap: () => controller.onMachineTap(machine),
                    ),
                  );
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}

class EntrepreneurZoneExpandableCard extends StatefulWidget {
  const EntrepreneurZoneExpandableCard({super.key});

  @override
  State<EntrepreneurZoneExpandableCard> createState() =>
      _EntrepreneurZoneExpandableCardState();
}

class _EntrepreneurZoneExpandableCardState
    extends State<EntrepreneurZoneExpandableCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),

        gradient: const LinearGradient(
          colors: [AppColors.primary, Color(0xff4B44D4)],
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withValues(alpha: 0.18),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),

                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),

                child: const Icon(
                  Icons.business_center_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),

              const SizedBox(width: 12),

              const Expanded(
                child: Text(
                  "📢 উদ্যোক্তা জোন প্রজেক্ট – নিয়ম ও শর্তাবলী",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          /// Expand Button
          GestureDetector(
            onTap: () {
              setState(() {
                isExpanded = !isExpanded;
              });
            },

            child: Row(
              children: [
                Text(
                  isExpanded ? "🔼 কম দেখুন" : "👉 আরো বিস্তারিত জানুন",
                  style: const TextStyle(
                    color: Colors.amber,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(width: 6),

                AnimatedRotation(
                  turns: isExpanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 300),

                  child: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: Colors.amber,
                  ),
                ),
              ],
            ),
          ),

          /// Expanded Content
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 350),

            crossFadeState: isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,

            firstChild: const SizedBox(),

            secondChild: Column(
              children: [
                const SizedBox(height: 18),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(20),

                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      /// Rule 1
                      Container(
                        padding: const EdgeInsets.all(14),

                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(18),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            const Text(
                              "১️⃣ রেজিস্ট্রেশন ও প্রশিক্ষণ আমাদের অফিসিয়াল YouTube চ্যানেলের মাধ্যমে সম্পন্ন করতে হবে।",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                height: 1.7,
                              ),
                            ),

                            const SizedBox(height: 10),

                            GestureDetector(
                              onTap: CommunityHelper.openYoutubeChannel,
                              child: const Text(
                                "YouTube চ্যানেল দেখতে ক্লিক করুন",
                                style: TextStyle(
                                  color: Colors.yellow,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      /// Rule 2
                      const Text(
                        "২️⃣ প্রশিক্ষণ সফলভাবে সম্পন্ন ও নির্ধারিত শর্ত পূরণ সাপেক্ষে কলম তৈরির মেশিন অথবা অন্যান্য মেশিন এবং একবার ফ্রি কাঁচামাল প্রদান করা হবে।\n\nপরবর্তীতে কাঁচামাল “উদ্যোক্তা জোন প্রজেক্ট” এর নির্ধারিত কাস্টমাইজ অর্ডার সিস্টেম থেকে সংগ্রহ করতে হবে।",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.7,
                        ),
                      ),

                      const SizedBox(height: 14),

                      /// Rule 3
                      const Text(
                        "৩️⃣ মেশিন ব্যবহার করে তৈরি করা কলম বা অন্যান্য পণ্য নিজ দায়িত্বে মার্কেটিং ও বিক্রি করতে হবে।",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.7,
                        ),
                      ),

                      const SizedBox(height: 14),

                      Container(
                        padding: const EdgeInsets.all(14),

                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(18),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            const Text(
                              "৪️⃣ প্রয়োজনীয় কাঁচামাল ও অন্যান্য সামগ্রী আমাদের নির্ধারিত সোর্স থেকে সংগ্রহ করতে হবে।",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                height: 1.7,
                              ),
                            ),

                            const SizedBox(height: 10),

                            GestureDetector(
                              onTap: () async {

                                await Clipboard.setData(
                                  const ClipboardData(
                                    text: '01744-993529',
                                  ),
                                );


                                AppToast.show("নাম্বার কপি করা হয়েছে");


                              },

                              child: const Row(
                                children: [

                                  Icon(
                                    Icons.copy,
                                    color: Colors.yellow,
                                    size: 18,
                                  ),

                                  SizedBox(width: 8),

                                  Text(
                                    "01744-993529",
                                    style: TextStyle(
                                      color: Colors.yellow,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      const Text(
                        "৫️⃣ মেশিনের সঠিক ব্যবহার নিশ্চিত করতে হবে। দীর্ঘ সময় ব্যবহার না করলে কর্তৃপক্ষ প্রয়োজনীয় সিদ্ধান্ত গ্রহণের অধিকার রাখবে।",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.7,
                        ),
                      ),

                      const SizedBox(height: 14),

                      const Text(
                        "৬️⃣ যদি মেশিন নিয়মিত ব্যবহার না করা হয় অথবা নির্ধারিত কাঁচামাল আমাদের নির্ধারিত সোর্স থেকে সংগ্রহ না করা হয়, তাহলে ২ মাস পর কর্তৃপক্ষ মেশিন ফেরত নেওয়ার অধিকার সংরক্ষণ করে।",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          height: 1.7,
                        ),
                      ),

                      const SizedBox(height: 14),

                      const Text(
                        "৭️⃣ সকল কার্যক্রম কোম্পানির নিয়ম ও শর্ত অনুযায়ী পরিচালিত হবে। কোনো ধরনের অনিয়ম, প্রতারণা বা অনৈতিক কার্যক্রম প্রমাণিত হলে সংশ্লিষ্ট অ্যাকাউন্ট সাময়িক বা স্থায়ীভাবে সাসপেন্ড করা হতে পারে।",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          height: 1.7,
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
    );
  }
}
