import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urban_company/utils/Utils.dart';

import '../AuthController.dart';

class LoginWithEmail_Controller extends GetxController {

  AuthController authController = Get.find<AuthController>();


  final TextEditingController textEditingControlle_Email =
      TextEditingController();
  final TextEditingController textEditingController_Password =
      TextEditingController();
  RxBool isPasswordHidden = true.obs;
  final formKey = GlobalKey<FormState>();

  RxBool isChecked = false.obs;

  void toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }

  @override
  void onInit() {
    textEditingControlle_Email.clear();
    textEditingController_Password.clear();
    super.onInit();
  }
  void checkEmail() {

    if (formKey.currentState!.validate()) {
      print("Email Success");
    }

  }


  void togglePassword() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  @override
  void onClose() {
    textEditingController_Password.dispose();
    textEditingControlle_Email.dispose();
    super.onClose();
  }
}
