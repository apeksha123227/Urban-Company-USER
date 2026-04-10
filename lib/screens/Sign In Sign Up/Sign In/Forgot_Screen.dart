import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:urban_company/screens/Sign%20In%20Sign%20Up/Sign%20In/Forgot_Controller.dart';
import 'package:urban_company/utils/App_colors.dart';
import 'package:urban_company/utils/Utils.dart';
import 'package:urban_company/widgets/Custom_Button.dart';
import 'package:urban_company/widgets/Custom_EditText.dart';
import '../../../widgets/Custom_Appbar.dart';
import '../../../widgets/Custom_Text.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class Forgot_Screen extends StatelessWidget {
  Forgot_Screen({super.key});

  final controller = Get.put(Forgot_Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      appBar: Custom_Appbar.SignIn_SigUP_Appbar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Form(
              key: controller.formKey,
              child: Obx(() {
                return AnimatedSwitcher(
                  duration: Duration(milliseconds: 400),
                  transitionBuilder: (child, animation) =>
                      FadeTransition(opacity: animation, child: child),
                  child: controller.currentColumn.value == 1
                      ? ForgotColumn()
                      : controller.currentColumn.value == 2
                      ? OptVerificationColumn(context)
                      : NewPasswordColumn(),
                );
              }),
            ),
          ),
        ),),
    );
  }

  Column ForgotColumn() {
    return Column(
      key: ValueKey(1),
      children: [
        Custom_Text.text_Bold_28("Forgot Password"),
        SizedBox(height: 10),
        Custom_Text.text_Regular_16(
          "No worries! Enter your registered email or phone number, and we’ll send you a reset link.",
          App_colors.black,
        ),
        SizedBox(height: 40),
        Custom_EditText(
          validator: (value) {
            return Utils.isValidEmail(value!.trim());
          },
          prefixIcon: Padding(
            padding: const EdgeInsets.all(15),
            child: SvgPicture.asset(
              "assets/images/email.svg",
              height: 10,
              width: 10,
            ),
          ),

          hintText: "Enter Your Email ",
          controller: controller.textEditingControlle_Email,
        ),
        SizedBox(height: 40),

        Custom_Button(
          text: "Send Reset Link",
          onClick: () {
            controller.checkEmail();
            controller.OptVerificationColumn();
          },
        ),
      ],
    );
  }

  Column OptVerificationColumn(BuildContext context) {
    return Column(
      key: ValueKey(2),
      children: [
        Custom_Text.text_Bold_28("OTP Verification"),
        SizedBox(height: 10),
        Custom_Text.text_Regular_16(
          "Enter the 4-digit code sent to your phone number/email.",
          App_colors.black,
        ),
        SizedBox(height: 20),
        PinCodeTextField(
          appContext: context,
          length: 4,
          keyboardType: TextInputType.number,
          autoFocus: true,
          animationType: AnimationType.fade,

          pinTheme: PinTheme(
            shape: PinCodeFieldShape.box,
            borderRadius: BorderRadius.circular(10),
            fieldHeight: 50,
            fieldWidth: 50,
            activeColor: Colors.orange,
            selectedColor: Colors.orange,
            inactiveColor: Colors.grey,
          ),

          onChanged: (value) {
            print(value);
          },

          onCompleted: (value) {
            print("OTP Entered: $value");
          },
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Custom_Text.text_Regular_14(
                  "Didn’t receive a code? ",
                  App_colors.black,
                ),
              ],
            ),
            InkWell(
              onTap: () {},
              child: Custom_Text.text_Regular_14(
                "Resend OTP",
                App_colors.orange,
              ),
            ),
          ],
        ),
        SizedBox(height: 40),
        Custom_Button(
          text: "submit",
          onClick: () {
            controller.NewPasswordColumn();
          },
        ),
      ],
    );
  }

  Column NewPasswordColumn() {
    return Column(
      key: ValueKey(3),
      children: [
        Custom_Text.text_Bold_28("Set a New Password"),
        SizedBox(height: 10),
        Custom_Text.text_Regular_16(
          "Enter a strong password to secure your account.",
          App_colors.black,
        ),
        SizedBox(height: 40),
        Obx(() {
          return Custom_EditText(
            obscureText: controller.isPasswordHidden.value,
            prefixIcon: Padding(
              padding: const EdgeInsets.all(12),
              child: SvgPicture.asset(
                "assets/images/Lock.svg",
                height: 10,
                width: 10,
              ),
            ),
            suffixIcon: InkWell(
              onTap: () {
                controller.togglePassword();
              },
              child: Padding(
                padding: const EdgeInsets.all(15),

                child: Icon(
                  controller.isPasswordHidden.value
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: App_colors.hintText,
                ),
              ),
            ),
            hintText: "Add new Password",
            controller: controller.textEditingController_Password,
          );
        }),
        SizedBox(height: 20),
        Obx(() {
          return Custom_EditText(
            obscureText: controller.isConformPasswordHidden.value,
            prefixIcon: Padding(
              padding: const EdgeInsets.all(12),
              child: SvgPicture.asset(
                "assets/images/Lock.svg",
                height: 10,
                width: 10,
              ),
            ),
            suffixIcon: InkWell(
              onTap: () {
                controller.toggleConformPassword();
              },
              child: Padding(
                padding: const EdgeInsets.all(15),

                child: Icon(
                  controller.isConformPasswordHidden.value
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: App_colors.hintText,
                ),
              ),
            ),
            hintText: "Confirm Password",
            controller: controller.textEditingController_ConformPassword,
          );
        }),
        SizedBox(height: 40),
        Custom_Button(
          text: "Update Password",
          onClick: () {},
        ),
      ],
    );
  }
}
