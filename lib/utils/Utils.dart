class Utils {

  // GoogleSign

  static const String serverClientId = "1039363994934-br8pef1583ed0vbj32m5lib56tmps1qi.apps.googleusercontent.com";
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
}