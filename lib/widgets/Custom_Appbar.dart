import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Custom_Appbar extends StatelessWidget implements PreferredSizeWidget {
  final Widget titleWidget;
  final bool centerTitle;
  final Widget? leading;
  final List<Widget>? actions;

  const Custom_Appbar({
    required this.titleWidget,
    this.centerTitle = true,
    this.leading,
    this.actions,
    Key? key,
  }) : super(key: key);

  factory Custom_Appbar.Home_Actions_Appbar(String title) {
    return Custom_Appbar(
        titleWidget: Text(
          title,
          style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black,
              fontSize: 20,
              fontFamily: 'OpenSans'
          ),
        ),
      leading: Builder(
        builder: (context) =>
            Row(
              children: [
                SizedBox(width: 15),
                IconButton(
                  icon: SvgPicture.asset(
                    "assets/images/backArrow.svg",
                    height: 35,
                    width: 35,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
      ),

    );
  }

  factory Custom_Appbar.SignIn_SigUP_Appbar() {
    return Custom_Appbar(
      titleWidget: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
         /* SvgPicture.asset("assets/images/backArrow.svg", height: 35, width: 35),
          const SizedBox(width: 5),*/
          const Text(
            "NeatNest",
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 20,
                fontFamily: 'OpenSans'

            ),
          ),
        ],
      ),
      leading: Builder(
        builder: (context) =>
            Row(
              children: [
                SizedBox(width: 15),
                IconButton(
                  icon: SvgPicture.asset(
                    "assets/images/backArrow.svg",
                    height: 35,
                    width: 35,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: centerTitle,
        leading: leading,
        title: titleWidget,
        actions: actions,
        leadingWidth: 70

    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
