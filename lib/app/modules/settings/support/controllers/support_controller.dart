import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportController extends GetxController {


  // ইউআরএল ওপেন করার মেইন ফাংশন
  static Future<void> launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    try {
      // এটি সরাসরি ব্রাউজার বা সংশ্লিষ্ট অ্যাপে লিঙ্কটি ওপেন করবে
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        throw Exception('Could not launch $urlString');
      }
    } catch (e) {
      print("লিঙ্ক ওপেন করতে সমস্যা হচ্ছে: $e");
    }
  }

  // হোয়াটসঅ্যাপ চ্যানেল ওপেন
  static void openWhatsApp() {
    launchURL("https://wa.me/8801744993529");
  }

  // টেলিগ্রাম গ্রুপ ওপেন
  static void openTelegram() {
    launchURL("https://t.me/LifeBoostOfficialHelpCenter");
  }

  // ফেসবুক গ্রুপ ওপেন
  static void openFacebook() {
    launchURL("https://www.facebook.com/share/1XgR86cjzp/");
  }

  /// IMO
  Future<void> openImo() => launchURL(
    "https://profile.imo.im/profileshare/shr.AAAAAAAAAAAAAAAAAAAAAJBa4f94ZxZjyamkvAQkfslgmuVSfWoZTfNen3PjOktJ",
  );





}