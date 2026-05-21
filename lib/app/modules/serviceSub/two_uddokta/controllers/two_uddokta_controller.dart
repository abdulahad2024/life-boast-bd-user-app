import 'package:get/get.dart';

class TwoUddoktaController extends GetxController {

  late String machineName;


  @override
  void onInit() {
    super.onInit();
    machineName = Get.arguments['name'];
    print(machineName);
  }


}