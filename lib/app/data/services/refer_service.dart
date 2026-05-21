import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/config/api_url.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReferService extends GetConnect {

  Future<Response> getReferralNetwork() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    return await get(
      ApiUrl.referralNetwork,
      headers: {
        'Authorization': 'Bearer $token',
        "Accept": "application/json"
      },
    );
  }
}


