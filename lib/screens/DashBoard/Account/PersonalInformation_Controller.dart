import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urban_company/screens/Sign In Sign Up/AuthController.dart';
import 'package:urban_company/Storage/SecureStorage.dart';
import 'package:urban_company/utils/App_colors.dart';

class PersonalInformation_Controller extends GetxController {
  final AuthController authController = Get.find<AuthController>();
  final SecureStorage secureStorage = SecureStorage();

  final TextEditingController textEditingControlle_Name =
  TextEditingController();
  final TextEditingController textEditingController_Email =
  TextEditingController();
  final TextEditingController textEditingController_DateOfBirth =
  TextEditingController();
  final TextEditingController textEditingController_PhoneNumber =
  TextEditingController();
  final TextEditingController textEditingController_Street =
  TextEditingController();
  final TextEditingController textEditingController_Savings =
  TextEditingController();

  RxString name = ''.obs;
  RxString email = ''.obs;
  RxString dateOfBirth = ''.obs;
  RxString phoneNumber = ''.obs;
  RxString gender = 'Male'.obs;
  RxString country = 'Pakistan'.obs;
  RxString city = 'Karachi'.obs;
  RxString street = ''.obs;
  RxString savings = ''.obs;

  List<String> genderOptions = ['Male', 'Female', 'Other'];
  List<String> countryOptions = ['Pakistan', 'USA', 'UK', 'Canada', 'Australia'];
  List<String> cityOptions = ['Karachi', 'Lahore', 'Islamabad', 'Rawalpindi', 'Multan'];

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  void loadUserData() {
    final user = authController.currentUser.value;
    if (user != null) {
      name.value = user.name ?? '';
      email.value = user.email ?? '';
      textEditingControlle_Name.text = name.value;
      textEditingController_Email.text = email.value;
    }
  }

  Future<void> updateUserData() async {
    final user = authController.currentUser.value;
    if (user != null) {
      user.name = textEditingControlle_Name.text;
      user.email = textEditingController_Email.text;
      name.value = textEditingControlle_Name.text;
      email.value = textEditingController_Email.text;
      authController.currentUser.value = user;
      await secureStorage.saveUser(user.encode());
      Get.snackbar("Success", "Personal information updated");
    }
  }

  Future<void> pickDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: App_colors.orange,
              onPrimary: Colors.white,
              onSurface: App_colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: App_colors.orange,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      textEditingController_DateOfBirth.text =
      "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
    }
  }


  @override
  void onClose() {
    textEditingControlle_Name.dispose();
    textEditingController_Email.dispose();
    textEditingController_DateOfBirth.dispose();
    textEditingController_PhoneNumber.dispose();
    textEditingController_Street.dispose();
    textEditingController_Savings.dispose();
    super.onClose();
  }
}
