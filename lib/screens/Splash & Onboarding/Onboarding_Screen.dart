import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urban_company/screens/Splash & Onboarding/GetStarted_Screen.dart';
import 'package:urban_company/screens/Splash & Onboarding/Onboarding_Controller.dart';
import 'package:flutter_swiper_view/flutter_swiper_view.dart';
import 'package:urban_company/utils/App_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:urban_company/widgets/Custom_Text.dart';

class Onboarding_Screen extends StatelessWidget {
  Onboarding_Screen({super.key});

  final controller = Get.put(Onboarding_Controller());

  // final SwiperController swiperController = SwiperController();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          children: [
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  "assets/images/appIcon.svg",
                  height: 20,
                  width: 20,
                ),
                SizedBox(width: 4),
                Text(
                  "NeatNest",
                  style: TextStyle(
                    fontSize: 24,
                    fontFamily: 'OpenSans',
                    color: App_colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 40),
            Expanded(
              child: Container(
                height: height,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Swiper(
                  controller: controller.swiperController,
                  itemCount: controller.sliderImageList.length,
                  autoplay: false,
                  onIndexChanged: (index) {
                    controller.currentIndex.value = index;
                  },
                  itemBuilder: (context, index) {
                    final item = controller.sliderImageList[index];
                    return Column(
                      children: [
                        Image.asset(
                          item.image,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),

            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  controller.sliderImageList.length,
                  (index) => Container(
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: controller.currentIndex.value == index
                          ? App_colors.orange
                          : App_colors.redLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 25),

            Obx(() {
              final item =
                  controller.sliderImageList[controller.currentIndex.value];
              return Column(
                children: [
                  Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 22,
                      fontFamily: 'OpenSans',
                      color: App_colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 10),
                  /* Text(
                    item.subtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: App_colors.blackLight,
                      fontSize: 16,
                      fontFamily: 'OpenSans',
                      fontWeight: FontWeight.w400,
                    ),
                  ),*/
                  Custom_Text.text_Regular_16(
                    item.subtitle,
                    App_colors.blackLight,
                  ),
                ],
              );
            }),
            SizedBox(height: 30),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: InkWell(
                    onTap: () {
                      Get.offAll(GetStarted_Screen());
                    },
                    child: Text(
                      "Skip",
                      style: TextStyle(
                        color: App_colors.skipText,
                        fontSize: 14,
                        fontFamily: 'OpenSans',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: App_colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),

                      onPressed: () {
                        controller.next();
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SvgPicture.asset(
                            "assets/images/NextArrow.svg",
                            height: 11,
                            width: 11,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
