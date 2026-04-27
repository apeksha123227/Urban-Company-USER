import 'package:get/get.dart';
import 'package:urban_company/Storage/SecureStorage.dart';
import 'package:urban_company/screens/DashBoard/DashBoard_Screen.dart';
import 'package:urban_company/screens/Sign%20In%20Sign%20Up/Sign%20In/FacebookAuthController.dart';
import 'package:urban_company/screens/Sign%20In%20Sign%20Up/Sign%20In/GoogleAuthService.dart';
import 'package:urban_company/utils/Utils.dart';

import 'UserModel.dart';

class AuthController extends GetxController {
  final GoogleAuthService googleAuthService = GoogleAuthService();
  final SecureStorage secureStorage = SecureStorage();

  final Facbookcontroller = Get.put(FacebookAuthController());

  // late GoogleSignIn _googleSignIn;

  Rx<UserModel?> currentUser = Rx<UserModel?>(null);

  @override
  void onInit() {
    super.onInit();

    Utils.checkLogin();
  }

  Future<void> googleLogin() async {
    try {
      final user = await googleAuthService.login();
      if (user == null) return;

      UserModel model = UserModel(
        uid: user.uid,
        name: user.displayName,
        email: user.email,
        image: user.photoURL,
      );

      currentUser.value = model;

      //save user
      await secureStorage.saveUser(model.encode());
      Get.snackbar(
        "Success",
        "Login Successful",
        snackPosition: SnackPosition.BOTTOM,
      );
      Get.offAll(() => DashBoard_Screen());
    } catch (e) {
      print("Error Login failed: $e");
      Get.snackbar(
        "Error",
        "Login failed: $e",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> logout() async {
    /* await googleAuthService.logout();
    await secureStorage.clearUser();
    currentUser.value = null;*/

    // google logout

    try {
      await googleAuthService.logout();
      await secureStorage.clearUser();
      Get.snackbar(
        "Success",
        "Logout Successful",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      print("Google logout error: $e");
    }

    // Facebook logout

    try {
      await Facbookcontroller.logout();
      await secureStorage.clearUser();
      Get.snackbar(
        "Success",
        "Logout Successful",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      print("Facebook logout error: $e");
    }
    await secureStorage.clearUser();
    currentUser.value = null;
  }
}
