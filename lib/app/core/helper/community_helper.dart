import 'package:url_launcher/url_launcher.dart';

class CommunityHelper {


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
    launchURL("https://whatsapp.com/channel/0029VbCw1DB6xCSGwYeUDd1d");
  }

  // টেলিগ্রাম গ্রুপ ওপেন
  static void openTelegram() {
    launchURL("https://t.me/lifeboostbdofficial");
  }

  // ফেসবুক গ্রুপ ওপেন
  static void openFacebook() {
    launchURL("https://www.facebook.com/share/g/1Jr5FuHYu5/");
  }

  // ইউটিউব চ্যানেল ওপেন
  static void openYouTube() {
    launchURL("https://youtube.com/@mdsakibahmed-382?si=_rOPdVByMLIrfYRc");
  }


 static Future<void> openYoutubeChannel() async {

    final Uri url = Uri.parse(
      'https://youtube.com/@mdsakibahmed-382?si=_rOPdVByMLIrfYRc',
    );

    if (await canLaunchUrl(url)) {
      await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    }
  }


}