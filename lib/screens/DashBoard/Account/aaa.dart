



import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urban_company/screens/DashBoard/Account/PersonalInformation_Controller.dart';
import 'package:urban_company/utils/App_colors.dart';
import 'package:urban_company/widgets/Custom_Appbar.dart';
import 'package:urban_company/widgets/Custom_Button.dart';
import 'package:urban_company/widgets/Custom_EditText.dart';
import 'package:urban_company/widgets/Custom_Text.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PersonalInformation_Screen extends StatelessWidget {
  PersonalInformation_Screen({super.key});

  final controller = Get.put(PersonalInformation_Controller());

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: App_colors.orange,
              onPrimary: Colors.white,
              onSurface: App_colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    /*if (picked != null) {
      String formattedDate = DateFormat('dd/MM/yyyy').format(picked);
      controller.textEditingController_DateOfBirth.text = formattedDate;
    }*/
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: Custom_Appbar.Home_Actions_Appbar("Personal Information"),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Picture Section
              Center(
                child: Stack(
                  children: [
                    Obx(() {
                      final user = controller.authController.currentUser.value;

                      if (user == null) {
                        return const CircleAvatar(
                          radius: 60,
                          child: CircularProgressIndicator(),
                        );
                      }

                      return CircleAvatar(
                        radius: 60,
                        backgroundColor: App_colors.redLight,
                        backgroundImage: user.image != null
                            ? NetworkImage(user.image!)
                            : null,
                        child: user.image == null
                            ? const Icon(
                          Icons.person,
                          size: 50,
                          color: App_colors.orange,
                        )
                            : null,
                      );
                    }),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: GestureDetector(
                        onTap: () {
                          // Add image picker functionality here
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: App_colors.orange,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 8,
                                offset: const Offset(2, 2),
                              )
                            ],
                          ),
                          child: const Icon(
                            Icons.edit_outlined,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Name Field
              Custom_Text.text_Regular_16("Name", App_colors.hintText),
              const SizedBox(height: 10),
              Custom_EditText(
                hintText: "Full name",
                controller: controller.textEditingControlle_Name,
              ),

              const SizedBox(height: 18),

              // Email Field
              Custom_Text.text_Regular_16("Email", App_colors.hintText),
              const SizedBox(height: 10),
              Custom_EditText(
                hintText: "Email address",
                controller: controller.textEditingController_Email,
              ),

              const SizedBox(height: 18),

              // Date of Birth Field
              Custom_Text.text_Regular_16("Date of Birth", App_colors.hintText),
              const SizedBox(height: 10),
              Custom_EditText(
                hintText: "DD/MM/YYYY",
                controller: controller.textEditingController_DateOfBirth,
                suffixIcon: GestureDetector(
                  onTap: () => _selectDate(context),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: SvgPicture.asset(
                      "assets/images/calendar.svg",
                      height: 20,
                      width: 20,
                    ),
                  ),
                ),
                //  onTap: () => _selectDate(context),
              ),

              const SizedBox(height: 18),

              // Phone Number Field
              Custom_Text.text_Regular_16("Phone Number", App_colors.hintText),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: App_colors.hintText.withOpacity(0.20),
                      blurRadius: 6,
                      offset: const Offset(0, 0),
                    ),
                  ],
                ),
                child: TextFormField(
                  controller: controller.textEditingController_PhoneNumber,
                  cursorColor: App_colors.hintText,
                  keyboardType: TextInputType.phone,
                  style: const TextStyle(
                    color: App_colors.black,
                    fontFamily: 'OpenSans',
                    fontSize: 15,
                  ),
                  decoration: InputDecoration(
                    prefixText: "+ ",
                    prefixStyle: const TextStyle(
                      color: App_colors.black,
                      fontFamily: 'OpenSans',
                      fontSize: 15,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintText: "300 123 4567",
                    hintStyle: TextStyle(
                      color: App_colors.hintText,
                      fontFamily: 'OpenSans',
                      fontSize: 15,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Gender Field
              Custom_Text.text_Regular_16("Gender", App_colors.hintText),
              const SizedBox(height: 10),
              Obx(
                    () => Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: App_colors.hintText.withOpacity(0.20),
                        blurRadius: 6,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  child: DropdownButtonFormField<String>(
                    value: controller.gender.value,
                    onChanged: (value) =>
                    controller.gender.value = value ?? 'Male',
                    items: controller.genderOptions.map((option) {
                      return DropdownMenuItem(
                        value: option,
                        child: Text(option),
                      );
                    }).toList(),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                    style: const TextStyle(
                      color: App_colors.black,
                      fontFamily: 'OpenSans',
                      fontSize: 15,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Country Field
              Custom_Text.text_Regular_16("Country", App_colors.hintText),
              const SizedBox(height: 10),
              Obx(
                    () => Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: App_colors.hintText.withOpacity(0.20),
                        blurRadius: 6,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  child: DropdownButtonFormField<String>(
                    value: controller.country.value,
                    onChanged: (value) =>
                    controller.country.value = value ?? 'Pakistan',
                    items: controller.countryOptions.map((option) {
                      return DropdownMenuItem(
                        value: option,
                        child: Text(option),
                      );
                    }).toList(),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                    style: const TextStyle(
                      color: App_colors.black,
                      fontFamily: 'OpenSans',
                      fontSize: 15,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // City Field
              Custom_Text.text_Regular_16("City", App_colors.hintText),
              const SizedBox(height: 10),
              Obx(
                    () => Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: App_colors.hintText.withOpacity(0.20),
                        blurRadius: 6,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  child: DropdownButtonFormField<String>(
                    value: controller.city.value,
                    onChanged: (value) =>
                    controller.city.value = value ?? 'Karachi',
                    items: controller.cityOptions.map((option) {
                      return DropdownMenuItem(
                        value: option,
                        child: Text(option),
                      );
                    }).toList(),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                    style: const TextStyle(
                      color: App_colors.black,
                      fontFamily: 'OpenSans',
                      fontSize: 15,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Street Field
              Custom_Text.text_Regular_16("Street", App_colors.hintText),
              const SizedBox(height: 10),
              Custom_EditText(
                hintText: "Street name",
                controller: controller.textEditingController_Street,
              ),

              const SizedBox(height: 18),

              // Savings Field
              Custom_Text.text_Regular_16("Savings", App_colors.hintText),
              const SizedBox(height: 10),
              Custom_EditText(
                hintText: "0",
                controller: controller.textEditingController_Savings,
              ),

              const SizedBox(height: 40),

              // Save Button
              SizedBox(
                width: double.infinity,
                child: Custom_Button(
                  text: "Save Changes",
                  onClick: () => controller.updateUserData(),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
