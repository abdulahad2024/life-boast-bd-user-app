import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/withdraw_history_controller.dart';

class WithdrawHistoryView extends GetView<WithdrawHistoryController> {
  const WithdrawHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('টাকা উত্তোলন ইতিহাস'),
      ),
      body: Obx(() {
        // ১. লোডিং স্টেট
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // ২. ডাটা না থাকলে
        if (controller.withdrawList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.history_toggle_off, size: 80, color: Colors.grey[300]),
                const SizedBox(height: 15),
                Text(
                  'কোনো উইথড্র হিস্ট্রি পাওয়া যায়নি',
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
              ],
            ),
          );
        }

        // ৩. লিস্ট ভিউ
        return RefreshIndicator(
          onRefresh: controller.fetchWithdrawHistory,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
            itemCount: controller.withdrawList.length,
            itemBuilder: (context, index) {
              var data = controller.withdrawList[index];
              return _buildHistoryCard(data);
            },
          ),
        );
      }),
    );
  }

  // কার্ড উইজেট (Modern Design)
  Widget _buildHistoryCard(Map<String, dynamic> data) {
    // স্ট্যাটাস অনুযায়ী রং এবং আইকন ঠিক করা
    Color statusColor = Colors.orange;
    String statusText = "পেন্ডিং";
    IconData statusIcon = Icons.access_time_filled;

    if (data['status'] == 'approved' || data['status'] == 'completed') {
      statusColor = Colors.green;
      statusText = "সফল";
      statusIcon = Icons.check_circle;
    } else if (data['status'] == 'rejected') {
      statusColor = Colors.red;
      statusText = "বাতিল";
      statusIcon = Icons.cancel;
    }

    // তারিখ ফরম্যাট (সার্ভার থেকে আসা তারিখটিকে একটু সুন্দর করা)
    String date = data['created_at'] != null
        ? data['created_at'].toString().split('T')[0] // শুধু YYYY-MM-DD অংশটি নেবে
        : 'N/A';

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // প্রথম সারি: মেথড এবং স্ট্যাটাস
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.account_balance_wallet, size: 20, color: Colors.blue),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    data['method'] ?? 'Unknown',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              // স্ট্যাটাস ব্যাজ
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(statusIcon, size: 14, color: statusColor),
                    const SizedBox(width: 5),
                    Text(
                      statusText,
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const Divider(height: 25, thickness: 1, color: Color(0xFFF0F0F0)),

          // দ্বিতীয় সারি: পরিমাণ এবং একাউন্ট নাম্বার
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("অ্যামাউন্ট", style: TextStyle(fontSize: 12, color: Colors.grey)),
                  const SizedBox(height: 4),
                  Text(
                    "৳ ${data['amount'] ?? '0'}",
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text("একাউন্ট নাম্বার", style: TextStyle(fontSize: 12, color: Colors.grey)),
                  const SizedBox(height: 4),
                  Text(
                    data['account_number'] ?? 'N/A',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black54),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 15),

          // তৃতীয় সারি: তারিখ
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 14, color: Colors.grey),
              const SizedBox(width: 6),
              Text(date, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}