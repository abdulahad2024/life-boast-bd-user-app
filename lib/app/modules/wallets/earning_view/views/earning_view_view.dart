import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import '../controllers/earning_view_controller.dart';

class EarningViewView extends GetView<EarningViewController> {
  const EarningViewView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),

      appBar: AppBar(
        title: Text(controller.pageTitle),
        elevation: 0,
        centerTitle: true,
      ),

      body: RefreshIndicator(
        onRefresh: controller.getHistory,
        color: AppColors.primary,

        child: Obx(() {

          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            );
          }

          return CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),

            slivers: [

              /// Top Summary Card
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Container(
                    width: double.infinity,

                    padding: const EdgeInsets.all(24),

                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          AppColors.primary,
                          AppColors.primaryLight,
                        ],

                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),

                      borderRadius: BorderRadius.circular(24),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.teal.withValues(alpha: 0.2),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        Text(
                          '${controller.pageTitle} এর মোট পরিমাণ',

                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          '৳ ${controller.totalSelectedEarnings.value.toStringAsFixed(2)}',

                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Roboto',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              /// History Title
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),

                  child: Text(
                    'ইনকাম বিবরণী লিস্ট',

                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),

              /// Empty State
              if (controller.earningList.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,

                  child: Center(
                    child: Text(
                      'এই সময়ে কোনো ইনকাম রেকর্ড নেই!',

                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 15,
                      ),
                    ),
                  ),
                )

              else

              /// History List
                SliverList(
                  delegate: SliverChildBuilderDelegate(

                        (context, index) {

                      final item =
                      controller.earningList[index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),

                        child: Container(

                          decoration: BoxDecoration(
                            color: Colors.white,

                            borderRadius:
                            BorderRadius.circular(16),

                            border: Border.all(
                              color: Colors.grey.withValues(
                                alpha: 0.08,
                              ),
                            ),

                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(
                                  alpha: 0.03,
                                ),

                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),

                          child: ListTile(

                            contentPadding:
                            const EdgeInsets.all(12),

                            leading: CircleAvatar(
                              radius: 24,

                              backgroundColor:
                              Colors.teal.withValues(
                                alpha: 0.1,
                              ),

                              backgroundImage:
                              item.sourceUser
                                  ?.profileImage !=
                                  null
                                  ? NetworkImage(
                                item.sourceUser!
                                    .profileImage!,
                              )
                                  : null,

                              child:
                              item.sourceUser
                                  ?.profileImage ==
                                  null
                                  ? Text(
                                'L${item.generationLevel}',

                                style:
                                const TextStyle(
                                  color:
                                  AppColors.primary,

                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              )
                                  : null,
                            ),

                            title: Row(
                              mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,

                              children: [

                                Expanded(
                                  child: Text(
                                    item.sourceUser?.name ??
                                        'কমিশন',

                                    style:
                                    const TextStyle(
                                      fontWeight:
                                      FontWeight.bold,

                                      fontSize: 14,
                                    ),

                                    maxLines: 1,
                                    overflow:
                                    TextOverflow.ellipsis,
                                  ),
                                ),

                                Text(
                                  '+ ৳${item.amount?.toStringAsFixed(1) ?? '0'}',

                                  style: const TextStyle(
                                    color: Colors.green,
                                    fontWeight:
                                    FontWeight.bold,

                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),

                            subtitle: Padding(
                              padding:
                              const EdgeInsets.only(
                                top: 6,
                              ),

                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,

                                children: [

                                  Text(
                                    item.description ??
                                        'কোনো বিবরণ নেই',

                                    style: TextStyle(
                                      color:
                                      Colors.grey.shade600,

                                      fontSize: 12,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    item.createdAt ?? '',

                                    style: TextStyle(
                                      color:
                                      Colors.grey.shade500,

                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },

                    childCount:
                    controller.earningList.length,
                  ),
                ),

              const SliverToBoxAdapter(
                child: SizedBox(height: 20),
              ),
            ],
          );
        }),
      ),
    );
  }
}