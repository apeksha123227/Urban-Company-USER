import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:urban_company/screens/DashBoard/Account/Account_Controller.dart';

import 'package:urban_company/screens/DashBoard/Account/Account_Screen.dart';
import 'package:urban_company/screens/DashBoard/Bookings/Bookings_Screen.dart';
import 'package:urban_company/screens/DashBoard/DashBoard_Controller.dart';
import 'package:urban_company/screens/DashBoard/Home/Home_Screen.dart';
import 'package:urban_company/screens/DashBoard/Services/Services_Screen.dart';
import 'package:urban_company/utils/App_colors.dart';

class DashBoard_Screen extends StatelessWidget {
  DashBoard_Screen({super.key});

  final controller = Get.put(DashBoard_Controller());
  final accountController = Get.put(Account_Controller());
  @override
  Widget build(BuildContext context) {
    final screen = [
      Home_Screen(),
      Services_Screen(),
      Bookings_Screen(),
      Account_Screen(),
    ];

    return Obx(() {
      return WillPopScope(
        onWillPop: () async {
          if (controller.selectedTabIndex.value != 0) {
            controller.selectedTabIndex.value = 0;
            return false;
          }
          return true;
        },
        child: Scaffold(
        //  body: screen[controller.selectedTabIndex.value],
          body: IndexedStack(
            index: controller.selectedTabIndex.value,
            children: screen,
          ),
          bottomNavigationBar: Material(
            elevation: 15,
            child: BottomNavigationBar(
              onTap: controller.changeTab,
              currentIndex: controller.selectedTabIndex.value,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: App_colors.orange,
              unselectedItemColor: App_colors.blackLight,
              backgroundColor: Colors.white,
              showUnselectedLabels: true,
        
              items: [
                BottomNavigationBarItem(
                  icon: SvgPicture.asset("assets/images/home.svg", colorFilter: ColorFilter.mode(App_colors.blackLight, BlendMode.srcIn)),
                  activeIcon: SvgPicture.asset("assets/images/home.svg", colorFilter: ColorFilter.mode(App_colors.orange, BlendMode.srcIn)),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset("assets/images/service.svg", colorFilter: ColorFilter.mode(App_colors.blackLight, BlendMode.srcIn)),
                  activeIcon: SvgPicture.asset("assets/images/service.svg", colorFilter: ColorFilter.mode(App_colors.orange, BlendMode.srcIn)),
                  label: "Services",
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset("assets/images/book.svg", colorFilter: ColorFilter.mode(App_colors.blackLight, BlendMode.srcIn)),
                  activeIcon: SvgPicture.asset("assets/images/book.svg", colorFilter: ColorFilter.mode(App_colors.orange, BlendMode.srcIn)),
                  label: "Bookings",
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset("assets/images/user.svg", colorFilter: ColorFilter.mode(App_colors.blackLight, BlendMode.srcIn)),
                  activeIcon: SvgPicture.asset("assets/images/user.svg", colorFilter: ColorFilter.mode(App_colors.orange, BlendMode.srcIn)),
                  label: "Profile",
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
