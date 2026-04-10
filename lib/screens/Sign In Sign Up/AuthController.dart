
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:urban_company/Storage/SecureStorage.dart';
import 'package:urban_company/screens/DashBoard/DashBoard_Screen.dart';
import 'package:urban_company/services/GoogleAuthService.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'Sign In/SignIn_Screen.dart';
import 'UserModel.dart';

class AuthController extends GetxController {
  final GoogleAuthService googleAuthService = GoogleAuthService();
  final SecureStorage secureStorage = SecureStorage();
 // late GoogleSignIn _googleSignIn;

  Rx<UserModel?> currentUser = Rx<UserModel?>(null);

  @override
  void onInit() {
    super.onInit();

    checkLogin();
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
      Get.snackbar("Success", "Login Successful",snackPosition: SnackPosition.BOTTOM);
      Get.offAll(() => DashBoard_Screen());
    } catch (e) {
      print("Error Login failed: $e");
      Get.snackbar("Error", "Login failed: $e");
    }
  }

  Future<void> checkLogin() async {
    String? data = await secureStorage.getUser();
    if (data != null) {
      currentUser.value = UserModel.decode(data);
      print("User already logged in");
    } else {
      print("User not logged in");
    }
  }

  Future<void> logout() async {
    await googleAuthService.logout();
    await secureStorage.clearUser();
    currentUser.value = null;
  }
}