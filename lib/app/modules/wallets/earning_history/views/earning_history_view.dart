import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/config/app_config.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import '../controllers/earning_history_controller.dart';

class EarningHistoryView extends GetView<EarningHistoryController> {
  const EarningHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EarningHistoryController());

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // মডার্ন লাইট ব্যাকগ্রাউন্ড
      appBar: AppBar(
        title: const Text(
          'ইনকাম ইতিহাস',
        ),

      ),
      body: RefreshIndicator(
        onRefresh: () => controller.getHistory(),
        color: Colors.teal,
        child: Obx(() {
          if (controller.isLoading.value) {
            return _buildShimmerLoading();
          }

          return CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // টোটাল আর্নিং ড্যাশবোর্ড কার্ড
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.primary, AppColors.primaryLight],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.teal.withOpacity(0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'মোট ইনকাম',
                          style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '৳${controller.totalReferEarnings.value.toStringAsFixed(2)}',
                          style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold, fontFamily: 'Roboto'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                  child: Text(
                    'সাম্প্রতিক ইনকাম ইতিহাস সমূহ',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                ),
              ),

              // হিস্ট্রি লিস্ট
              controller.earningList.isEmpty
                  ? const SliverFillRemaining(
                child: Center(
                  child: Text(
                    'এখনো কোনো ইনকাম রেকর্ড নেই!',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ),
              )
                  : SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final item = controller.earningList[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.withOpacity(0.1)),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),
                          leading: CircleAvatar(
                            radius: 26,
                            backgroundColor: Colors.teal.withOpacity(0.1),
                            backgroundImage: item.sourceUser?.profileImage != null
                                ? NetworkImage("${AppConfig.apiBaseUrl}/${item.sourceUser!.profileImage!}")
                                : null,
                            child: item.sourceUser?.profileImage == null
                                ? Text(
                              'L${item.generationLevel}',
                              style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold, fontSize: 16),
                            )
                                : null,
                          ),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  item.sourceUser?.name ?? 'ইউজার',
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(
                                '+ ৳${item.amount?.toStringAsFixed(1)}',
                                style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                            ],
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 6.0),
                            child: Text(
                              item.description ?? '',
                              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  childCount: controller.earningList.length,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 20)),
            ],
          );
        }),
      ),
    );
  }

  // লোডিং স্টেটের জন্য সিম্পল শিমার/প্লেসহোল্ডার ইফেক্ট
  Widget _buildShimmerLoading() {
    return ListView.builder(
      itemCount: 5,
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: Container(
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const SizedBox(width: 12),
                CircleAvatar(radius: 25, backgroundColor: Colors.grey.shade200),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: 12, width: 100, color: Colors.grey.shade200),
                      const SizedBox(height: 8),
                      Container(height: 10, width: 200, color: Colors.grey.shade200),
                    ],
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