import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urban_company/screens/DashBoard/Account/PersonalInformation_Controller.dart';
import 'package:urban_company/utils/App_colors.dart';
import 'package:urban_company/widgets/Custom_Appbar.dart';
import 'package:urban_company/widgets/Custom_Button.dart';
import 'package:urban_company/widgets/Custom_EditText.dart';
import 'package:urban_company/widgets/Custom_Text.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:urban_company/widgets/DropDownWidget.dart';

class PersonalInformation_Screen extends StatelessWidget {
  PersonalInformation_Screen({super.key});

  final controller = Get.put(PersonalInformation_Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: Custom_Appbar.Home_Actions_Appbar("Personal Information"),
      body: Column(

        children: [
         Expanded(
           child: SingleChildScrollView(
             child: Padding(
               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   Center(
                     child: Stack(
                       children: [
                         Obx(() {
                           final user = controller.authController.currentUser.value;

                           if (user == null) {
                             return const CircleAvatar(
                               radius: 55,
                               child: CircularProgressIndicator(),
                             );
                           }

                           return CircleAvatar(
                             radius: 55,
                             backgroundColor: App_colors.redLight,
                             backgroundImage: user.image != null
                                 ? NetworkImage(user.image!)
                                 : null,
                             child: user.image == null
                                 ? const Icon(
                               Icons.person,
                               size: 40,
                               color: App_colors.orange,
                             )
                                 : null,
                           );
                         }),
                         Positioned(
                           right: 0,
                           bottom: 0,
                           child: Container(
                             padding: const EdgeInsets.all(7),
                             decoration: BoxDecoration(
                               color: App_colors.redLight,
                               shape: BoxShape.circle,
                               border: Border.all(color: Colors.white, width: 3),
                             ),
                             child: const Icon(
                               Icons.edit_outlined,
                               size: 14,
                               color: App_colors.orange,
                             ),
                           ),
                         ),
                       ],
                     ),
                   ),

                   const SizedBox(height: 30),

                   Custom_Text.text_Regular_16("Name", App_colors.hintText),
                   SizedBox(height: 10),
                   Custom_EditText(
                     hintText: "Name",
                     controller: controller.textEditingControlle_Name,
                   ),
                   SizedBox(height: 10),
                   Custom_Text.text_Regular_16("Email", App_colors.hintText),
                   SizedBox(height: 10),
                   Custom_EditText(
                     hintText: "Email",
                     controller: controller.textEditingController_Email,
                   ),
                   SizedBox(height: 10),
                   Custom_Text.text_Regular_16("Date of Birth", App_colors.hintText),
                   SizedBox(height: 10),
                   Custom_EditText(
                     hintText: "21/11/1999",
                     controller: controller.textEditingController_DateOfBirth,
                     //readOnly: true,
                     suffixIcon: Padding(
                       padding: const EdgeInsets.all(12),
                       child: InkWell(
                         onTap: () => controller.pickDate(context),
                         child: SvgPicture.asset(
                           "assets/images/calendar.svg",
                           height: 10,
                           width: 10,
                         ),
                       ),
                     ),
                   ),
                   SizedBox(height: 10),
                   Custom_Text.text_Regular_16("Phone Number", App_colors.hintText),
                   SizedBox(height: 10),
                   Custom_EditText(
                     hintText: "+92 306 8572 831",
                     keyboardType: TextInputType.number,
                     length: 10,
                     controller: controller.textEditingController_PhoneNumber,
                     prefixIcon: CountryCodePicker(
                       onChanged: (country) {
                         print(country.dialCode);
                       },
                       flagWidth: 20,
                       padding: EdgeInsets.zero,
                       initialSelection: 'IN',
                       favorite: ['+91', 'IN'],
                       showCountryOnly: false,
                       showOnlyCountryWhenClosed: false,
                       alignLeft: false,
                     ),
                   ),
                   SizedBox(height: 10),
                   Custom_Text.text_Regular_16("Gender", App_colors.hintText),
                   SizedBox(height: 10),
                   DropDownWidget(
                     value: controller.gender,
                     options: controller.genderOptions,
                     hint: "Gender",
                   ),
                   SizedBox(height: 10),
                   Row(
                     children: [
                       Expanded
                         (
                         child: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,

                           children: [
                             Custom_Text.text_Regular_16("Country", App_colors.hintText),
                             SizedBox(height: 10),
                             DropDownWidget(
                               value: controller.country,
                               options: controller.countryOptions,
                               hint: "Country",
                             ),
                           ],
                         ),
                       ),
                       SizedBox(width: 10,),
                       Expanded(
                         child: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Custom_Text.text_Regular_16("City", App_colors.hintText),
                             SizedBox(height: 10),
                             DropDownWidget(
                               value: controller.city,
                               options: controller.cityOptions,
                               hint: "City",
                             ),
                           ],
                         ),
                       ),
                     ],
                   ),
                   SizedBox(height: 10),
                   Custom_Text.text_Regular_16("Street", App_colors.hintText),
                   SizedBox(height: 10),
                   Custom_EditText(
                     hintText: "Street",
                     controller: controller.textEditingController_Street,
                   ),
                   const SizedBox(height: 40),
                 ],
               ),
             ),
           ),
         ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 20,
                  offset: Offset(0, -4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Custom_Button(
                text: "Save Changes",
                onClick: () => controller.updateUserData(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
