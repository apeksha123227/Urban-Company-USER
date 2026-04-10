import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../AuthController.dart';


class SignUp_Controller extends GetxController{
  AuthController authController = Get.find<AuthController>();

  final TextEditingController textEditingControlle_User=TextEditingController();
  final TextEditingController textEditingControlle_Email=TextEditingController();
  final TextEditingController textEditingController_Password=TextEditingController();
  RxBool isPasswordHidden = true.obs;
  final formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    textEditingControlle_User.clear();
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

    textEditingControlle_User.dispose();
    textEditingController_Password.dispose();
    textEditingControlle_Email.dispose();
    super.onClose();
  }
}