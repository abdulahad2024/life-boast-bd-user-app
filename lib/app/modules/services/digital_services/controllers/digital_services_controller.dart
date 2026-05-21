import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class DigitalServicesController extends GetxController {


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
  Future<void> openWhatsApp() async {
    launchURL("https://wa.me/8801787080257");
  }



  // ফেসবুক গ্রুপ ওপেন
  Future<void> openFacebook() async {
    launchURL("https://www.facebook.com/share/1DiJKFFiTe/");
  }

  /// IMO
  Future<void> openImo() => launchURL(
    "https://profile.imo.im/profileshare/shr.AAAAAAAAAAAAAAAAAAAAAHPU5V2NLXriV61uc_zQIFQ3K2Lz5EYSEpNGa38niIOp",
  );





}
