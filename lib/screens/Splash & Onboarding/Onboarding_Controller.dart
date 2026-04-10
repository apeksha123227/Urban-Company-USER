import 'package:flutter_swiper_view/flutter_swiper_view.dart';
import 'package:get/get.dart';
import 'package:urban_company/screens/Splash & Onboarding/Model/SliderModel.dart';

import 'GetStarted_Screen.dart';

class Onboarding_Controller extends GetxController {
  RxInt currentIndex = 0.obs;
  final SwiperController swiperController = SwiperController();
  final RxList<SliderModel> sliderImageList = [
    SliderModel(
      image: 'assets/images/tab1.png',
      title: "Easy Booking",
      subtitle:
      "Choose from a variety of professional cleaning and home services, all at your fingertips.",
    ),
    SliderModel(
      image: 'assets/images/tab2.png',
      title: "Secure Payments",
      subtitle:
      "Pay securely using your preferred method, whether it's online, bank transfer, or cash on delivery.",
    ),
    SliderModel(
      image: 'assets/images/tab3.png',
      title: "Verified Professionals",
      subtitle:
      "Every service provider is background-checked and trained to ensure high-quality service.",
    ),
  ].obs;

  void changeIndex(int index) {
    currentIndex.value = index;
  }
  void next() {
    final total = sliderImageList.length;

    if (currentIndex.value < total - 1) {
      swiperController.next();
    } else {
      Get.offAll( GetStarted_Screen());
         }
  }


}