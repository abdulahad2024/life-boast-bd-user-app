import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:life_boost_bd/app/core/helper/helper.dart';
import 'package:life_boost_bd/app/modules/auth/profile_view/controllers/profile_view_controller.dart';
import 'package:life_boost_bd/app/modules/serviceSub/two_uddokta/controllers/two_uddokta_controller.dart';
import 'package:life_boost_bd/app/widgets/common/custom_toast.dart';
import '../../../../data/services/uddokta_service.dart';

class UddoktaApplyController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();
  final UddoktaService _service = Get.put(UddoktaService());

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final instructionController = TextEditingController();


  var passportImage = Rxn<File>();
  var nidFrontImage = Rxn<File>();
  var nidBackImage = Rxn<File>();

  var selectedDistrict = "".obs;
  var selectedUpazila = "".obs;
  var isLoading = false.obs;

  final Map<String, List<String>> locationData = {
    // ঢাকা বিভাগ
    "ঢাকা": ["নবাবগঞ্জ", "দোহার", "কেরাণীগঞ্জ", "সাভার", "ধামরাই"],
    "গাজীপুর": ["গাজীপুর সদর", "কালিয়াকৈর", "কালীগঞ্জ", "কাপাসিয়া", "শ্রীপুর"],
    "নারায়ণগঞ্জ": ["নারায়ণগঞ্জ সদর", "বন্দর", "সোনারগাঁ", "রূপগঞ্জ", "আড়াইহাজার"],
    "মুন্সিগঞ্জ": ["মুন্সিগঞ্জ সদর", "সিরাজদিখান", "শ্রীনগর", "লৌহজং", "টঙ্গীবাড়ী", "গজারিয়া"],
    "মানিকগঞ্জ": ["মানিকগঞ্জ সদর", "সাটুরিয়া", "সিংগাইর", "শিবালয়", "হরিরামপুর", "ঘিওর", "দৌলতপুর"],
    "নরসিংদী": ["নরসিংদী সদর", "পলাশ", "রায়পুরা", "বেলাবো", "মনোহরদী", "শিবপুর"],
    "ফরিদপুর": ["আলফাডাঙ্গা", "ভাঙ্গা", "বোয়ালমারী", "চরভদ্রাসন", "ফরিদপুর সদর", "মধুখালী", "নগরকান্দা", "সদরপুর", "সালথা"],
    "রাজবাড়ী": ["রাজবাড়ী সদর", "গোয়ালন্দ", "পাংশা", "বালিয়াকান্দি", "কালুখালী"],
    "গোপালগঞ্জ": ["গোপালগঞ্জ সদর", "কাশিয়ানী", "কোটালীপাড়া", "মুকসুদপুর", "টুঙ্গিপাড়া"],
    "মাদারীপুর": ["মাদারীপুর সদর", "রাজৈর", "শিবচর", "কালকিনি", "ডাসার"],
    "শরীয়তপুর": ["শরীয়তপুর সদর", "নড়িয়া", "জাজিরা", "ডামুড্যা", "ভেদরগঞ্জ", "গোসাইরহাট"],
    "কিশোরগঞ্জ": ["কিশোরগঞ্জ সদর", "করিমগঞ্জ", "তাড়াইল", "হোসেনপুর", "পাকুন্দিয়া", "কটিয়াদী", "কুলিয়ারচর", "ভৈরব", "বাজিতপুর", "নিকলী", "মিঠামইন", "অষ্টগ্রাম", "ইটনা"],
    "টাঙ্গাইল": ["টাঙ্গাইল সদর", "ঘাটাইল", "বাসাইল", "ভূঞাপুর", "ধনবাড়ী", "দেলদুয়ার", "গোপালপুর", "কালিহাতী", "মধুপুর", "মির্জাপুর", "নাগরপুর", "সখীপুর"],

    // চট্টগ্রাম বিভাগ
    "চট্টগ্রাম": ["চট্টগ্রাম সদর", "হাটহাজারী", "ফটিকছড়ি", "রাউজান", "রাঙ্গুনিয়া", "পটিয়া", "আনোয়ারা", "বোয়ালখালী", "চন্দনাইশ", "সাতকানিয়া", "লোহাগাড়া", "বাঁশখালী", "সীতাকুণ্ড", "মিরসরাই", "কর্ণফুলী"],
    "কক্সবাজার": ["কক্সবাজার সদর", "চকরিয়া", "টেকনাফ", "রামু", "পেকুয়া", "মহেশখালী", "কুতুবদিয়া", "উখিয়া", "ঈদগাঁও"],
    "কুমিল্লা": ["কুমিল্লা সদর", "আদর্শ সদর", "নাঙ্গলকোট", "লাকসাম", "চান্দিনা", "দেবিদ্বার", "দাউদকান্দি", "মুরাদনগর", "বরুড়া", "বুড়িচং", "ব্রাহ্মণপাড়া", "মনোহরগঞ্জ", "হোমনা", "মেঘনা", "তিতাস"],
    "নোয়াখালী": ["নোয়াখালী সদর", "বেগমগঞ্জ", "চাটখিল", "কোম্পানীগঞ্জ", "সেনবাগ", "সোনাইমুড়ী", "সুবর্ণচর", "হাতিয়া", "কবিরহাট"],
    "ফেনী": ["ফেনী সদর", "দাগনভূঞা", "ছাগলনাইয়া", "ফুলগাজী", "পরশুরাম", "সোনাগাজী"],
    "ব্রাহ্মণবাড়িয়া": ["ব্রাহ্মণবাড়িয়া সদর", "আখাউড়া", "নবীনগর", "কসবা", "বাঞ্ছারামপুর", "বিজয়নগর", "সরাইল", "নাসিরনগর", "আশুগঞ্জ"],
    "চাঁদপুর": ["চাঁদপুর সদর", "হাজীগঞ্জ", "শাহরাস্তি", "কচুয়া", "মতলব দক্ষিণ", "মতলব উত্তর", "ফরিদগঞ্জ", "হাইমচর"],
    "লক্ষ্মীপুর": ["লক্ষ্মীপুর সদর", "কমলনগর", "রায়পুর", "রামগঞ্জ", "রামগতি"],
    "রাঙ্গামাটি": ["রাঙ্গামাটি সদর", "বাঘাইছড়ি", "বরকল", "কাউখালী", "বিলাইছড়ি", "কাপ্তাই", "জুরাছড়ি", "লংগদু", "নানিয়ারচর", "রাজস্থলী"],
    "খাগড়াছড়ি": ["খাগড়াছড়ি সদর", "দীঘিনালা", "পানছড়ি", "মাটিরাঙ্গা", "রামগড়", "মহালছড়ি", "মানিকছড়ি", "লক্ষ্মীছড়ি"],
    "বান্দরবান": ["বান্দরবান সদর", "আলীকদম", "নাইক্ষ্যংছড়ি", "রোয়াংছড়ি", "রুমা", "থানচি", "লামা"],

    // রাজশাহী বিভাগ
    "রাজশাহী": ["রাজশাহী সদর", "বাঘা", "বাগমারা", "মোহনপুর", "চারঘাট", "দুর্গাপুর", "পুঠিয়া", "গোদাগাড়ী", "তানোর"],
    "বগুড়া": ["বগুড়া সদর", "আদমদীঘি", "গাবতলী", "শেরপুর", "নন্দীগ্রাম", "কাহালু", "শাজাহানপুর", "ধুনট", "সারিয়াকান্দি", "সোনাতলা", "শিবগঞ্জ"],
    "পাবনা": ["পাবনা সদর", "ঈশ্বরদী", "আটঘরিয়া", "চাটমোহর", "বেড়া", "ফরিদপুর", "ভাঙ্গুড়া", "সাঁথিয়া", "সুজানগর"],
    "সিরাজগঞ্জ": ["সিরাজগঞ্জ সদর", "কাজিপুর", "বেলকুচি", "উল্লাপাড়া", "শাহজাদপুর", "কামারখন্দ", "রায়গঞ্জ", "তাড়াশ", "চৌহালী"],
    "নওগাঁ": ["নওগাঁ সদর", "রানীনগর", "আত্রাই", "বদলগাছী", "মান্দা", "পত্নীতলা", "ধামইরহাট", "নিয়ামতপুর", "মহাদেবপুর", "পোরশা", "সাপাহার"],
    "নাটোর": ["নাটোর সদর", "বাগাতিপাড়া", "বড়াইগ্রাম", "গুরুদাসপুর", "লালপুর", "সিংড়া", "নলডাঙ্গা"],
    "জয়পুরহাট": ["জয়পুরহাট সদর", "আক্কেলপুর", "কালাই", "ক্ষেতলাল", "পাঁচবিবি"],
    "চাঁপাইনবাবগঞ্জ": ["চাঁপাইনবাবগঞ্জ সদর", "শিবগঞ্জ", "গোমস্তাপুর", "নাচোল", "ভোলাহাট"],

    // খুলনা বিভাগ
    "খুলনা": ["খুলনা সদর", "কয়রা", "পাইকগাছা", "দিঘলিয়া", "রূপসা", "তেরখাদা", "ডুমুরিয়া", "বটিয়াঘাটা", "দাকোপ"],
    "যশোর": ["যশোর সদর", "বাঘারপাড়া", "অভয়নগর", "কেশবপুর", "ঝিকরগাছা", "শার্শা", "মনিরামপুর", "চৌগাছা"],
    "সাতক্ষীরা": ["সাতক্ষীরা সদর", "কলারোয়া", "তালা", "কালিগঞ্জ", "শ্যামনগর", "আশাশুনি", "দেবহাটা"],
    "কুষ্টিয়া": ["কুষ্টিয়া সদর", "কুমারখালী", "দৌলতপুর", "মিরপুর", "ভেড়ামারা", "খোকসা"],
    "মাগুরা": ["মাগুরা সদর", "শ্রীপুর", "শালিখা", "মহম্মদপুর"],
    "মেহেরপুর": ["মেহেরপুর সদর", "গাংনী", "মুজিবনগর"],
    "ঝিনাইদহ": ["ঝিনাইদহ সদর", "শৈলকুপা", "হরিণাকুণ্ডু", "কালীগঞ্জ", "কোটচাঁদপুর", "মহেশপুর"],
    "চুয়াডাঙ্গা": ["চুয়াডাঙ্গা সদর", "আলমডাঙ্গা", "জীবননগর", "দামুড়হুদা"],
    "নড়াইল": ["নড়াইল সদর", "কালিয়া", "লোহাগড়া"],
    "বাগেরহাট": ["বাগেরহাট সদর", "ফকিরহাট", "মোল্লাহাট", "কচুয়া", "রামপাল", "মোরেলগঞ্জ", "শরণখোলা", "মোংলা", "চিতলমারী"],

    // বরিশাল বিভাগ
    "বরিশাল": ["বরিশাল সদর", "বাকেরগঞ্জ", "বাবুগঞ্জ", "উজিরপুর", "বানারীপাড়া", "গৌরনদী", "আগৈলঝাড়া", "মেহেন্দিগঞ্জ", "মুলাদী", "হিজলা"],
    "ভোলা": ["ভোলা সদর", "দৌলতখান", "বোরহানউদ্দিন", "লালমোহন", "চরফ্যাশন", "মনপুরা", "তজুমদ্দিন"],
    "পটুয়াখালী": ["পটুয়াখালী সদর", "বাউফল", "দশমিনা", "গলাচিপা", "কলাপাড়া", "মির্জাগঞ্জ", "রাঙ্গাবালী"],
    "পিরোজপুর": ["পিরোজপুর সদর", "নাজিরপুর", "কাউখালী", "নেছারাবাদ", "ভাণ্ডারিয়া", "মঠবাড়িয়া", "ইন্দুরকানী"],
    "বরগুনা": ["বরগুনা সদর", "আমতলী", "পাথরঘাটা", "বেতাগী", "বামনা", "তালতলী"],
    "ঝালকাঠি": ["ঝালকাঠি সদর", "নলছিটি", "রাজাপুর", "কাঁঠালিয়া"],

    // সিলেট বিভাগ
    "সিলেট": ["সিলেট সদর", "গোলাপগঞ্জ", "বিশ্বনাথ", "দক্ষিণ সুরমা", "বালাগঞ্জ", "কানাইঘাট", "গোয়াইনঘাট", "কোম্পানীগঞ্জ", "জৈন্তাপুর", "ফেঞ্চুগঞ্জ", "জকিগঞ্জ", "বিয়ানীবাজার", "ওসমানীনগর"],
    "মৌলভীবাজার": ["মৌলভীবাজার সদর", "কমলগঞ্জ", "কুলাউড়া", "রাজনগর", "শ্রীমঙ্গল", "বড়লেখা", "জুড়ী"],
    "হবিগঞ্জ": ["হবিগঞ্জ সদর", "নবীগঞ্জ", "বাহুবল", "আজমিরীগঞ্জ", "বানিয়াচং", "লাখাই", "চুনারুঘাট", "মাধবপুর", "শায়েস্তাগঞ্জ"],
    "সুনামগঞ্জ": ["সুনামগঞ্জ সদর", "শান্তিগঞ্জ", "দিরাই", "শাল্লা", "জামালগঞ্জ", "ধর্মপাশা", "মধ্যনগর", "ছাতক", "জগন্নাথপুর", "দোয়ারাবাজার", "তাহিরপুর"],

    // রংপুর বিভাগ
    "রংপুর": ["রংপুর সদর", "মিঠাপুকুর", "পীরগঞ্জ", "বদরগঞ্জ", "তারাগঞ্জ", "গঙ্গাচড়া", "কাউনিয়া", "পীরগাছা"],
    "দিনাজপুর": ["দিনাজপুর সদর", "বিরল", "বিরামপুর", "বীরগঞ্জ", "বোচাগঞ্জ", "চিরিরবন্দর", "ফুলবাড়ী", "ঘোড়াঘাট", "হাকিমপুর", "কাহারোল", "খানসামা", "নবাবগঞ্জ", "পার্বতীপুর"],
    "নীলফামারী": ["নীলফামারী সদর", "ডোমোর", "ডিমলা", "জলঢাকা", "কিশোরগঞ্জ", "সৈয়দপুর"],
    "কুড়িগ্রাম": ["কুড়িগ্রাম সদর", "নাগেশ্বরী", "ভুরুঙ্গামারী", "ফুলবাড়ী", "রাজারহাট", "উলিপুর", "চিলমারী", "রৌমারী", "রাজিবপুর"],
    "লালমনিরহাট": ["লালমনিরহাট সদর", "আদিতমারী", "কালীগঞ্জ", "হাতীবান্ধা", "পাটগ্রাম"],
    "পঞ্চগড়": ["পঞ্চগড় সদর", "আটোয়ারী", "বোদা", "দেবীগঞ্জ", "তেঁতুলিয়া"],
    "ঠাকুরগাঁও": ["ঠাকুরগাঁও সদর", "বালিয়াডাঙ্গী", "হরিপুর", "পীরগঞ্জ", "রানীশংকৈল"],
    "গাইবান্ধা": ["গাইবান্ধা সদর", "ফুলছড়ি", "গোবিন্দগঞ্জ", "পলাশবাড়ী", "সাদুল্লাপুর", "সাঘাটা", "সুন্দরগঞ্জ"],

    // ময়মনসিংহ বিভাগ
    "ময়মনসিংহ": ["ময়মনসিংহ সদর", "মুক্তাগাছা", "ফুলবাড়ীয়া", "ভালুকা", "গফরগাঁও", "ত্রিশাল", "ঈশ্বরগঞ্জ", "নান্দাইল", "ফুলপুর", "ধোবাউড়া", "হালুয়াঘাট", "গৌরীপুর"],
    "জামালপুর": ["জামালপুর সদর", "দেওয়ানগঞ্জ", "ইসলামপুর", "মাদারগঞ্জ", "মেলান্দহ", "সরিষাবাড়ী", "বকশীগঞ্জ"],
    "শেরপুর": ["শেরপুর সদর", "নালিতাবাড়ী", "শ্রীবরদী", "ঝিনাইগাতী", "নকলা"],
    "নেত্রকোণা": ["নেত্রকোণা সদর", "আটপাড়া", "বারহাট্টা", "দুর্গাপুর", "খালিয়াজুরী", "কলমাকান্দা", "কেন্দুয়া", "মদন", "মোহনগঞ্জ", "পূর্বধলা"],
  };


  Future<void> pickImage(String type) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 50);
    if (image != null) {
      if (type == 'passport') passportImage.value = File(image.path);
      else if (type == 'nid_front') nidFrontImage.value = File(image.path);
      else if (type == 'nid_back') nidBackImage.value = File(image.path);
    }
  }

  void onDistrictChange(String? v) {
    selectedDistrict.value = v ?? "";
    selectedUpazila.value = "";
  }

  void onUpazilaChange(String? v) => selectedUpazila.value = v ?? "";

  String? validateField(String? value, String fieldName) {
    if (value == null || value.isEmpty) return '$fieldName লিখুন';
    return null;
  }

  String machineName = "";



  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is Map) {
      machineName = Get.arguments['name'] ?? "";
      print("Received Machine Name: $machineName");
    }
  }


  void submitApplication() async {
    ProfileViewController profileCtrl;
    try {
      profileCtrl = Get.find<ProfileViewController>();
    } catch (e) {
      profileCtrl = Get.put(ProfileViewController());

    }
    final String rawStatus = profileCtrl.userData.value['uddokta_verify']?.toString() ?? 'none';
    print("Current Database Status in App: $rawStatus");

    var user = profileCtrl.userData;

    print(user['uddokta_verify']);


    final String userStatus = rawStatus.toLowerCase();
    bool isAlreadyVerified = userStatus == 'verified';

    if (formKey.currentState == null || !formKey.currentState!.validate()) {
      AppToast.show("সব তথ্য সঠিকভাবে পূরণ করুন");
      return;
    }

    if (passportImage.value == null) {
      AppToast.show("পাসপোর্ট সাইজ ছবি আপলোড করুন");
      return;
    }

    if (nidFrontImage.value == null || nidBackImage.value == null) {
      AppToast.show("এনআইডির উভয় পাশের ছবি আপলোড করুন");
      return;
    }

    if (nameController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty) {
      AppToast.show("নাম এবং মোবাইল নম্বর দিন");
      return;
    }

    if (selectedDistrict.value.isEmpty ||
        selectedUpazila.value.isEmpty) {
      AppToast.show("জেলা এবং উপজেলা নির্বাচন করুন");
      return;
    }

    if (addressController.text.trim().isEmpty) {
      AppToast.show("ঠিকানা দিন");
      return;
    }



    try {
      isLoading.value = true;

      Map<String, String> body = {
        'name': nameController.text.trim(),
        'phone': phoneController.text.trim(),
        'district': selectedDistrict.value,
        'upazila': selectedUpazila.value,
        'address': addressController.text.trim(),
        'instruction': instructionController.text.trim(),
        'machine_name': machineName,
      };

      final response = await _service.submitApplication(
        body: body,
        passportImg: passportImage.value,
        nidFrontImg: nidFrontImage.value,
        nidBackImg: nidBackImage.value,
      );

      final dynamic responseData = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {

        await profileCtrl.fetchUserProfile();
        print("Status after update: ${profileCtrl.userData['uddokta_verify']}");

        String successMessage = responseData['message'] ?? "সফল হয়েছে";

        // ডায়ালগ দেখানো
        showCustomDialog(
          title: "সফল!",
          message: successMessage,
        );



      } else if (response.statusCode == 400) {
        showCustomDialog(
          title: "ব্যর্থ!!",
          message: responseData['message'] ?? "ব্যালেন্স অপর্যাপ্ত",isError: true);

      } else if (response.statusCode == 403) {
        showCustomDialog(
            title: "ব্যর্থ!!",
            message: responseData['message'] ?? "পর্যাপ্ত রেফারেল নেই",isError: true);
      } else if (response.statusCode == 422) {
        AppToast.show(responseData['message'] ?? "তথ্যগুলো সঠিক নয়");
      } else {
        AppToast.show(responseData['message'] ?? "সার্ভারে সমস্যা হয়েছে (${response.statusCode})");
      }

    } catch (e) {
      debugPrint("Application Error: $e");
      AppToast.show("নেটওয়ার্ক সমস্যা অথবা ত্রুটি দেখা দিয়েছে");
    } finally {
      isLoading.value = false;
    }
  }


  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    instructionController.dispose();
    super.onClose();
  }
}