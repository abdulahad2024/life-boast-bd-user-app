import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:life_boost_bd/app/modules/serviceSub/customize_order/views/customize_order_view.dart';

import 'package:life_boost_bd/app/modules/services/secure_order/views/secure_order_view.dart';

import '../controllers/two_secure_order_controller.dart';

class TwoSecureOrderView extends GetView<TwoSecureOrderController> {
  const TwoSecureOrderView({super.key});

  @override
  Widget build(BuildContext context) {

    final primaryColor = Theme.of(context).primaryColor;

    return DefaultTabController(
      length: 2,

      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),

        appBar: AppBar(
          elevation: 0,



          title: Text(
            'সুরক্ষিত অর্ডার',
          ),

          centerTitle: true,

          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),

            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),

              padding: const EdgeInsets.all(4),

              decoration: BoxDecoration(
                color: Colors.grey[200], // ট্যাবারের ব্যাকগ্রাউন্ড

                borderRadius: BorderRadius.circular(12),
              ),

              child: TabBar(
                indicatorSize: TabBarIndicatorSize.tab,

                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),

                  color: primaryColor,

                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.3),

                      blurRadius: 8,

                      offset: const Offset(0, 2),
                    ),
                  ],
                ),

                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.grey[600],
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),

                unselectedLabelStyle: const TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: 14,
                ),

                tabs: const [
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Icon(Icons.security_rounded, size: 18),

                        SizedBox(width: 8),

                        Text('সাধারণ অর্ডার'),
                      ],
                    ),
                  ),

                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Icon(Icons.dashboard_customize_rounded, size: 18),

                        SizedBox(width: 8),

                        Text('কাস্টমাইজ অর্ডার'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        body: TabBarView(
          physics: BouncingScrollPhysics(),

          children: [SecureOrderView(), CustomizeOrderView()],
        ),
      ),
    );
  }


}
