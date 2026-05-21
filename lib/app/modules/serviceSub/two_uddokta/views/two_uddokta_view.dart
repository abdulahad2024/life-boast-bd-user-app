import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:life_boost_bd/app/modules/serviceSub/customize_uddokta/views/customize_uddokta_view.dart';
import 'package:life_boost_bd/app/modules/serviceSub/uddokta_apply/views/uddokta_apply_view.dart';

import '../controllers/two_uddokta_controller.dart';

class TwoUddoktaView extends GetView<TwoUddoktaController> {
  const TwoUddoktaView({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;

    return DefaultTabController(
      length: 2,

      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),

        appBar: AppBar(
          elevation: 0,

          title: Text('উদ্যোক্তা জোন আবেদন'),

          centerTitle: true,

          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),

            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),

              padding: const EdgeInsets.all(4),

              decoration: BoxDecoration(
                color: Colors.grey[200],

                borderRadius: BorderRadius.circular(12),
              ),

              child: TabBar(
                indicatorSize: TabBarIndicatorSize.tab,

                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),

                  color: primaryColor,

                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withValues(alpha: 0.3),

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
                        Icon(Icons.apps, size: 18),

                        SizedBox(width: 8),

                        Text('সাধারণ আবেদন'),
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

          children: [UddoktaApplyView(), CustomizeUddoktaView()],
        ),
      ),
    );
  }
}
