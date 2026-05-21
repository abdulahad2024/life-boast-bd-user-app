import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import 'package:life_boost_bd/app/widgets/common/custom_button.dart';
import 'package:life_boost_bd/app/widgets/common/custom_text_field.dart';
import 'package:life_boost_bd/app/widgets/common/custom_toast.dart';
import '../../../../routes/app_pages.dart';
import '../../../../widgets/common/custom_dropdown_field.dart' show CustomDropdownField;
import '../controllers/add_balance_controller.dart';
import '../views/widgets/deposit_balance_card.dart';

class AddBalanceView extends GetView<AddBalanceController> {
  const AddBalanceView({super.key});

  @override
  Widget build(BuildContext context) {
    // কন্ট্রোলার নিশ্চিত করা
    final AddBalanceController controller = Get.put(AddBalanceController());

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text("ব্যালেন্স যোগ করুন"),
        centerTitle: true,
        actions: [
          IconButton(
              onPressed: () {
                Get.toNamed(Routes.DEPOSIT_HISTORY);
              },
              icon: const Icon(Icons.history))
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const DepositBalanceCard(),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- পেমেন্ট ইনস্ট্রাকশনカード ---
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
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
                        const Text(
                          "নিচের নম্বরে টাকা পাঠিয়ে তথ্য দিন",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                        const SizedBox(height: 12),
                        InkWell(
                          onTap: () {
                            Clipboard.setData(const ClipboardData(text: "01744993529")).then((_) {
                              AppToast.show("নম্বরটি কপি করা হয়েছে");
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 12),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: Colors.blue.withOpacity(0.2)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.copy,
                                    size: 18, color: AppColors.primary),
                                const SizedBox(width: 10),
                                const Text(
                                  "01744993529",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),


                        const Text(
                          "1️⃣ ডিপোজিট নির্দেশনা\n"
                              "📌 বিকাশ, নগদ বা রকেটে যত টাকা Send Money করবেন,\n"
                              "✅ ঠিক সেই পরিমাণ নিচের বাটন থেকে সিলেক্ট করুন।\n"
                              "📌 এরপর আপনার Transaction ID প্রদান করুন।\n"
                              "✅ ডিপোজিট রিকোয়েস্ট সম্পন্ন হওয়ার\n"
                              "📌 ১–২৪ ঘণ্টার মধ্যে ব্যালেন্স যুক্ত করা হবে।",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                            height: 1.6,
                          ),
                        ),

                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // ২. পেমেন্ট মেথড ড্রপডাউন
                  Obx(() => CustomDropdownField(
                    title: "পেমেন্ট মেথড সিলেক্ট করুন",
                    hint: "মেথড বেছে নিন",
                    items: controller.paymentMethods,
                    value: controller.selectedMethod.value.isEmpty ? null : controller.selectedMethod.value,
                    onChanged: (val) => controller.setMethod(val),
                  )),

                  const SizedBox(height: 20),

                  // ৩. নম্বর ফিল্ড
                  CustomTextField(
                    title: "নম্বর",
                    hintText: "আপনার নম্বর দিন",
                    controller: controller.phoneController,
                    keyboardType: TextInputType.phone,
                    icon: Icons.phone_android,
                  ),

                  const SizedBox(height: 20),

                  // ৪. পরিমাণ ফিল্ড (Read-only এবং আপনার রিকোয়ার্ড টেক্সট সেট করা হয়েছে)
                  CustomTextField(
                    title: "পরিমাণ",
                    maxLines: 2,
                    hintText: "যত টাকা Send Money করেছেন, নিচের বাটন থেকে একই পরিমাণ সিলেক্ট করুন।",
                    controller: controller.amountController,
                    readOnly: true, // কিবোর্ড আসবে না, টাইপ করা লকড
                    icon: Icons.account_balance_wallet,
                  ),

                  const SizedBox(height: 20),

                  // ৫. "পরিমাণ সিলেক্ট করুন" টেক্সট হেডিং
                  const Text(
                    "পরিমাণ সিলেক্ট করুন",
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Colors.black87),
                  ),
                  const SizedBox(height: 10),

                  // ৬. পরিমাণ সিলেক্ট গ্রিড বাটনসমূহ (৭০ থেকে ১০০০)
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

                  const SizedBox(height: 25),

                  // ৭. ট্রানজেকশন আইডি ফিল্ড
                  CustomTextField(
                    title: "ট্রানজেকশন আইডি",
                    hintText: "ট্রানজেকশন আইডি (TrxID)",
                    controller: controller.trxController,
                    keyboardType: TextInputType.text,
                    icon: Icons.verified_user,
                  ),

                  const SizedBox(height: 10),
                  const Text(
                    "💰 দ্রুত ও নিরাপদ ডিপোজিট সুবিধা\n"
                        "✅ সর্বনিম্ন ডিপোজিট ৳৭০ টাকা।\n"
                        "⏳ ডিপোজিট করার পর সাধারণত ১২–২৪ ঘণ্টার মধ্যে আপনার ব্যালেন্স যুক্ত করা হয়।\n"
                        "✅ নিরাপদ ও নির্ভরযোগ্য ডিপোজিট সিস্টেম।",

                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 35),

                  // ৮. সাবমিট বাটন
                  Obx(() => CustomButton(
                    isLoading: controller.isLoading.value,
                    text: 'ডিপোজিট রিকোয়েস্ট পাঠান',
                    onPressed: () => controller.depositBalance(),
                  )),
                  const SizedBox(height: 20),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}