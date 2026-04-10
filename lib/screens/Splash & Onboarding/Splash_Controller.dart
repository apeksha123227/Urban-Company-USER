import 'package:get/get.dart';
import 'package:urban_company/Storage/SecureStorage.dart';
import 'package:urban_company/screens/DashBoard/DashBoard_Screen.dart';
import 'package:urban_company/screens/Splash & Onboarding/Onboarding_Screen.dart';

import '../Sign In Sign Up/AuthController.dart';
import '../Sign In Sign Up/UserModel.dart';

class Splash_Controller extends GetxController {
  AuthController authController = Get.find<AuthController>();
  final SecureStorage secureStorage = SecureStorage();

  @override
  void onInit() {
    super.onInit();
    goToNextScreen();
  }

  void goToNextScreen() async {
    await Future.delayed(Duration(seconds: 3));

    String? data = await secureStorage.getUser();

    if (data != null) {
      authController.currentUser.value = UserModel.decode(data);
      print("User already logged in");

      Get.offAll(() => DashBoard_Screen());
    } else {
      print("User not logged in");

      Get.offAll(() => Onboarding_Screen());
    } /*
    }
    if (authController.currentUser.value != null) {
      Get.offAll(() => DashBoard_Screen());

    } else {
      Get.offAll(() => Onboarding_Screen());

    }*/
  }
}
