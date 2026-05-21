import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import 'package:life_boost_bd/app/modules/auth/profile_view/controllers/profile_view_controller.dart';
import 'package:life_boost_bd/app/routes/app_pages.dart';
import 'package:life_boost_bd/app/widgets/common/custom_button.dart';
import 'package:life_boost_bd/app/widgets/common/custom_text_field.dart';
import '../../../../widgets/common/custom_dropdown_field.dart' show CustomDropdownField;
import '../controllers/withdraw_controller.dart';

class WithdrawView extends GetView<WithdrawController> {
  const WithdrawView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("টাকা উত্তোলন"),
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(Routes.WITHDRAW_HISTORY);
            },
            icon: const Icon(Icons.history),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ১. ব্যালেন্স হেডার (গ্রেডিয়েন্ট কার্ড)
            const BalanceCard(),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 15),

                  // ২. পেমেন্ট মেথড ড্রপডাউন
                  Obx(() => CustomDropdownField(
                    title: "পেমেন্ট মেথড সিলেক্ট করুন",
                    hint: "পেমেন্ট মেথড বেছে নিন",
                    items: controller.paymentMethods,
                    value: controller.selectedMethod.value.isEmpty
                        ? null
                        : controller.selectedMethod.value,
                    onChanged: (val) => controller.setMethod(val),
                  )),

                  const SizedBox(height: 25),

                  // ৩. ইনপুট ফিল্ডসমূহ
                  CustomTextField(
                    title: "নম্বর",
                    hintText: "আপনার নম্বর দিন",
                    controller: controller.phoneController,
                    keyboardType: TextInputType.phone,
                    icon: Icons.phone_android,
                  ),
                  const SizedBox(height: 25),

                  // ৪. পরিমাণ সিলেক্ট গ্রিড
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "পরিমাণ",
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Colors.black87),
                      ),
                      const SizedBox(height: 10),

                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 2.3,
                        ),
                        itemCount: controller.quickAmounts.length,
                        itemBuilder: (context, index) {
                          final amount = controller.quickAmounts[index];

                          return Obx(() {
                            bool isSelected = controller.inputAmount.value == amount;

                            return InkWell(
                              onTap: () => controller.selectQuickAmount(amount),
                              borderRadius: BorderRadius.circular(12),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Theme.of(context).primaryColor.withOpacity(0.15)
                                      : Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: isSelected
                                        ? Theme.of(context).primaryColor
                                        : Colors.transparent,
                                    width: 1.5,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  amount.toInt().toString(),
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: isSelected
                                        ? Theme.of(context).primaryColor
                                        : Colors.black87,
                                  ),
                                ),
                              ),
                            );
                          });
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Obx(() {
                    double amount = controller.inputAmount.value;
                    double charge = 5.0;
                    double totalWillCut = amount + charge;

                    if (amount < 50) return const SizedBox.shrink();

                    return Container(
                      margin: const EdgeInsets.only(top: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Icon(Icons.receipt_long, color: Colors.blue),
                              SizedBox(width: 8),
                              Text(
                                "উত্তোলন বিবরণী",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          _rowItem("উত্তোলন পরিমাণ", "৳${amount.toStringAsFixed(2)}",
                              Icons.arrow_upward),
                          const SizedBox(height: 8),
                          _rowItem("উত্তোলন চার্জ: ৫ টাকা (ফিক্সড)", "৳${charge.toStringAsFixed(2)}",
                              Icons.money_off),
                          const SizedBox(height: 8),
                          const Divider(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "ব্যালেন্স থেকে মোট কাটবে",
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                              ),
                              Text(
                                "৳${totalWillCut.toStringAsFixed(2)}",
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.redAccent,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 15),

                  const Text(
                    "💸 দ্রুত ও নিরাপদ উত্তোলন সুবিধা\n"
                        "✅ প্রতি উত্তোলনে মাত্র ৳৫ সার্ভিস চার্জ প্রযোজ্য।\n"
                        "⏳ উত্তোলনের টাকা সাধারণত ১২–৫০ ঘণ্টার মধ্যে সম্পন্ন করা হয়।\n"
                        "✅ নিরাপদ ও নির্ভরযোগ্য ট্রানজেকশন সিস্টেম।",

                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Obx(() => CustomButton(
                    isLoading: controller.isLoading.value,
                    text: "টাকা উত্তোলনের অনুরোধ পাঠান",
                    onPressed:  () => controller.withdrawRequest(),
                  )),

                  const SizedBox(height: 40),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rowItem(String title, String value, IconData icon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: Colors.grey.shade700),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 13,
              ),
            ),
          ],
        ),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class BalanceCard extends GetView<ProfileViewController> {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final balance = double.tryParse(
          controller.userData['main_balance'].toString()
      ) ?? 0.0;

      return Container(
        width: double.infinity,
        margin: const EdgeInsets.all(15),
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, Color(0xFF6366F1)],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            const Text(
              "বর্তমান ব্যালেন্স",
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 10),
            Text(
              "৳ ${balance % 1 == 0 ? balance.toInt() : balance.toStringAsFixed(2)}",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      );
    });
  }
}