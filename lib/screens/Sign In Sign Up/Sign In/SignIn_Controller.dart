import 'package:get/get.dart';
import 'package:urban_company/screens/Sign%20In%20Sign%20Up/Sign%20In/FacebookAuthController.dart';

import '../AuthController.dart';

class SignIn_Controller extends GetxController {
  AuthController authController = Get.find<AuthController>();
  FacebookAuthController facebookAuthController = Get.put(
    FacebookAuthController(),
  );
}
