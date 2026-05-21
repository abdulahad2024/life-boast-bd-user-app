import 'package:get/get.dart';
import 'package:life_boost_bd/app/routes/app_pages.dart';

class UdokktaZonesController extends GetxController {

  final List<String> allMachines = [
    "কলম তৈরির মেশিন", "এলইডি লাইট তৈরির মেশিন", "মোমবাতি তৈরির মেশিন",
    "চানাচুর তৈরির মেশিন", "আইস ললি তৈরির মেশিন", "রবো/স্ন্যাক্স তৈরির মেশিন",
    "কাপ সিলিং মেশিন", "লিচু পুডিং তৈরির মেশিন", "মশার কয়েল তৈরির মেশিন",
    "পেপার পার কাটিং মেশিন", "স্ক্রাইভার প্যাকিং মেশিন", "জুস কাপ সিলিং মেশিন",
    "বার্মিস স্যান্ডেল তৈরির মেশিন", "অটো রাইস মিল মেশিন", "ডিটারজেন্ট পাউডার মিক্সার মেশিন",
    "হাওয়াই মিঠাই তৈরির মেশিন", "ডিম কেক তৈরির মেশিন", "পিনআপ মেশিন",
    "স্পাইরাল বাইন্ডিং মেশিন", "গ্লু বাইন্ডিং মেশিন", "ঝুড়ি ভাজার মেশিন"
  ];

  var displayedMachines = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    displayedMachines.assignAll(allMachines);
  }

  void filterSearch(String query) {
    if (query.isEmpty) {
      displayedMachines.assignAll(allMachines);
    } else {
      displayedMachines.assignAll(
        allMachines
            .where((m) => m.toLowerCase().contains(query.toLowerCase()))
            .toList(),
      );
    }
  }

  void onMachineTap(String machineName) {
    Get.toNamed(Routes.TWO_UDDOKTA, arguments: {
      'name': machineName,
    });
  }


}