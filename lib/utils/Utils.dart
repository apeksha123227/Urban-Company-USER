import 'package:get/get.dart';
import 'package:urban_company/Storage/SecureStorage.dart';

import '../screens/Sign In Sign Up/UserModel.dart';

class Utils {
  // GoogleSign

  static const String serverClientId =
      "1039363994934-br8pef1583ed0vbj32m5lib56tmps1qi.apps.googleusercontent.com";
  static const String secureStorageKeyUser = "user";

  // API

  static const String baseUrl = "https://example.com/api/";

  static const String sendOtp = "send-otp";
  static const String verifyOtp = "verify-otp";

  static String? isValidEmail(String email) {
    RegExp emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');

    if (email.isEmpty) {
      return "Email is required";
    }
    if (!emailRegex.hasMatch(email)) {
      return "Enter valid email";
    }

    return null;
  }

  //checkLogin

  static Future<void> checkLogin() async {
    final SecureStorage secureStorage = SecureStorage();
    Rx<UserModel?> currentUser = Rx<UserModel?>(null);

    String? data = await secureStorage.getUser();
    if (data != null) {
      currentUser.value = UserModel.decode(data);
      print("User already logged in");
    } else {
      print("User not logged in");
    }
  }
}
