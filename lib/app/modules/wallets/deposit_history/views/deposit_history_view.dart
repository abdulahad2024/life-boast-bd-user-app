import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/deposit_history_controller.dart';

class DepositHistoryView extends GetView<DepositHistoryController> {
  const DepositHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: const Text('ডিপোজিট ইতিহাস'),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.depositList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.account_balance_wallet_outlined, size: 70, color: Colors.grey[300]),
                const SizedBox(height: 10),
                const Text('কোনো ডিপোজিট রেকর্ড পাওয়া যায়নি', style: TextStyle(color: Colors.grey)),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.fetchDepositHistory,
          child: ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: controller.depositList.length,
            itemBuilder: (context, index) {
              var data = controller.depositList[index];
              return _buildDepositCard(data);
            },
          ),
        );
      }),
    );
  }

  Widget _buildDepositCard(Map<String, dynamic> data) {
    // স্ট্যাটাস অনুযায়ী বাংলা টেক্সট এবং রং
    Color statusColor = Colors.orange;
    String statusText = "পেন্ডিং";
    IconData statusIcon = Icons.hourglass_empty;

    if (data['status'] == 'approved' || data['status'] == 'completed') {
      statusColor = Colors.green;
      statusText = "সফল";
      statusIcon = Icons.check_circle_outline;
    } else if (data['status'] == 'rejected') {
      statusColor = Colors.red;
      statusText = "বাতিল";
      statusIcon = Icons.highlight_off;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 5)),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // মেথড নাম
              Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.green.withValues(alpha: 0.1),
                    child: const Icon(Icons.add_card, size: 18, color: Colors.green),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    data['method'] ?? 'N/A',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
              // স্ট্যাটাস ব্যাজ
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(statusIcon, size: 14, color: statusColor),
                    const SizedBox(width: 4),
                    Text(
                      statusText,
                      style: TextStyle(color: statusColor, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _infoColumn("পরিমাণ", "৳ ${data['amount']}"),
              _infoColumn("ট্রানজেকশন আইডি", data['transaction_id'] ?? 'N/A', crossAxisAlignment: CrossAxisAlignment.end),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                data['created_at'] != null ? data['created_at'].toString().split('T')[0] : '',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              Text(
                "নম্বর: ${data['sender_number'] ?? 'N/A'}",
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoColumn(String label, String value, {CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.start}) {
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
      ],
    );
  }
}