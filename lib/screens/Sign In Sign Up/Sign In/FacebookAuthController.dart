import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:get/get.dart';
import 'package:urban_company/Storage/SecureStorage.dart';
import 'package:urban_company/screens/DashBoard/DashBoard_Screen.dart';

import '../../../utils/Utils.dart';
import '../UserModel.dart';

class FacebookAuthController extends GetxController {
  var isLoading = false.obs;
  var userData = {}.obs;
  final SecureStorage secureStorage = SecureStorage();
  Rx<UserModel?> currentUser = Rx<UserModel?>(null);

  @override
  void onInit() {
    super.onInit();

    Utils.checkLogin();
  }

  Future<void> loginWithFacebook() async {
    try {
      isLoading.value = true;

      final result = await FacebookAuth.instance.login(
        permissions: ["email", "public_profile"],
      );

      if (result.status == LoginStatus.success) {
        final data = await FacebookAuth.instance.getUserData();

        userData.value = data;

        //save user
        UserModel model = UserModel(
          uid: data['id'] ?? '',
          name: data['name'] ?? '',
          email: data['email'] ?? '',
          image: data['picture']?['data']?['url'] ?? '',
        );

        currentUser.value = model;

        await secureStorage.saveUser(model.encode());
        Get.snackbar(
          "Success",
          "Login Successful",
          snackPosition: SnackPosition.BOTTOM,
        );
        Get.offAll(() => DashBoard_Screen());
      } else if (result.status == LoginStatus.cancelled) {
        Get.snackbar(
          "Cancelled",
          "Login Cancelled",
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        Get.snackbar(
          "Error",
          result.message ?? "Login Failed",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await FacebookAuth.instance.logOut();
    userData.clear();
  }
}
