import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urban_company/screens/DashBoard/Account/Account_Controller.dart';
import 'package:urban_company/screens/Sign%20In%20Sign%20Up/Sign%20In/SignIn_Screen.dart';
import 'package:urban_company/utils/App_colors.dart';
import 'package:urban_company/widgets/Custom_Appbar.dart';

import '../../../widgets/Custom_Row.dart';
import 'PersonalInformation_Screen.dart';

class Account_Screen extends StatelessWidget {
  Account_Screen({super.key});

  // final controller = Get.put(Account_Controller());
  final controller = Get.find<Account_Controller>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: Custom_Appbar.Home_Actions_Appbar("Profile"),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [
            Obx(() {
              final user = controller.authController.currentUser.value;

              return Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Container(
                    height: 130,
                    decoration: BoxDecoration(
                      color: Colors.deepOrange,
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),

                  Positioned(
                    bottom: -60,
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              backgroundColor: App_colors.redLight,
                              radius: 55,
                              backgroundImage:
                                  (user != null &&
                                      user.image != null &&
                                      user.image!.isNotEmpty)
                                  ? NetworkImage(user.image!)
                                  : null,
                              child:
                                  (user == null ||
                                      user.image == null ||
                                      user.image!.isEmpty)
                                  ? const Icon(
                                      Icons.person,
                                      size: 40,
                                      color: App_colors.orange,
                                    )
                                  : null,
                            ),

                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: Container(
                                padding: EdgeInsets.all(7),
                                decoration: BoxDecoration(
                                  color: App_colors.redLight,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 3,
                                  ),
                                ),
                                child: Icon(
                                  Icons.edit_outlined,
                                  size: 14,
                                  color: App_colors.orange,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }),
            SizedBox(height: 90),
            Custom_Row(
              image: "assets/images/user.svg",
              text: "Personal Information",
              color: Colors.white,
              onClick: () {
                Get.to(() => PersonalInformation_Screen());
              },
            ),
            SizedBox(height: 12),
            Custom_Row(
              image: "assets/images/translate.svg",
              text: "Language",
              color: Colors.white,
              onClick: () {},
            ),
            SizedBox(height: 12),
            /*Custom_Row(
              image: "assets/images/logout.svg",
              text: "Logout",
              color: App_colors.redLight,
              onClick: () async {
                print("object");
                */
                await controller.authController.logout();
              //  Get.back();

                Get.offAll(SignIn_Screen());
              },
            ),
          ],
        ),
      ),
    );
  }
}
