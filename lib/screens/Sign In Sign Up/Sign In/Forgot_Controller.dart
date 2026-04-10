import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urban_company/utils/Utils.dart';

class Forgot_Controller extends GetxController {
  final TextEditingController textEditingControlle_Email =
      TextEditingController();
  final formKey = GlobalKey<FormState>();
  final TextEditingController textEditingController_ConformPassword =
  TextEditingController();
  final TextEditingController textEditingController_Password =
  TextEditingController();
  RxBool isPasswordHidden = true.obs;
  RxBool isConformPasswordHidden = true.obs;

  RxInt currentColumn = 1.obs;


 void OptVerificationColumn() {
    currentColumn.value = 2;
  }
 void NewPasswordColumn() {
    currentColumn.value = 3;
  }



  @override
  void onInit() {
    textEditingControlle_Email.clear();
    textEditingController_ConformPassword.clear();
    textEditingController_Password.clear();

    super.onInit();
  }

  void togglePassword() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }void toggleConformPassword() {
    isConformPasswordHidden.value = !isConformPasswordHidden.value;
  }

  void checkEmail() {
    if (formKey.currentState!.validate()) {
      print("Email Success");
    }
  }

  @override
  void onClose() {
    textEditingControlle_Email.dispose();
    textEditingController_ConformPassword.dispose();
    textEditingController_Password.dispose();

    super.onClose();
  }
}
