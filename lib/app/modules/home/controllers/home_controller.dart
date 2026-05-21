import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:life_boost_bd/app/data/model/service_model.dart';
import 'package:life_boost_bd/app/modules/auth/profile/views/profile_view.dart';
import 'package:life_boost_bd/app/modules/main/job/views/job_view.dart';
import 'package:life_boost_bd/app/modules/main/main/views/main_view.dart';
import 'package:life_boost_bd/app/modules/main/reselling/views/reselling_view.dart';
import 'package:life_boost_bd/app/modules/wallets/wallet/views/wallet_view.dart';

class HomeController extends GetxController {
  var selectedIndex = 0.obs;

  // ৫টি আলাদা পেজের লিস্ট
  final List<Widget> pages = [
    MainView(),
    ResellingView(),
     WalletView(),
    JobView(),
    ProfileView(),
  ];

  void changeIndex(int index) {
    selectedIndex.value = index;
  }
}