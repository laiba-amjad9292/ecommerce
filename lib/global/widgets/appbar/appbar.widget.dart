import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ecommerce/utils/constants/app_colors.util.dart';
import 'package:ecommerce/utils/theme/text_styles.util.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Color titleColor;
  final Color appBarColor;
  final bool backButton;
  final List<Widget> actions;
  final bool centeredTitle;
  final double? logoHeight;
  final double? logoWidth;
  final bool showLogo;
  final Function? onPop;

  CustomAppBar({
    this.title,
    this.titleColor = AppColors.color101828,
    this.appBarColor = AppColors.scaffoldColor,
    this.backButton = true,
    this.actions = const [],
    this.centeredTitle = false,
    this.logoWidth = 70,
    this.logoHeight = 70,
    this.showLogo = false,
    this.onPop,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: AppColors.scaffoldColor,
      backgroundColor: appBarColor,
      automaticallyImplyLeading: backButton,
      leading: backButton
          ? IconButton(
              icon: Icon(
                Icons.arrow_back_ios_new,
                color: titleColor,
                size: 20.w,
              ),
              onPressed: () {
                if (Get.currentRoute == '/MainNavigationPage') {
                  // Get.find<NavBarController>().changeTab(0);
                } else {
                  if (onPop == null) {
                    Get.back();
                  } else {
                    onPop!();
                  }
                }
              },
            )
          : null,
      title: !showLogo
          ? Text(
              title ?? "",
              style: stylew600(color: titleColor, size: 16),
            )
          : Image.asset(
              "assets/images/app_logo.png",
              width: logoWidth,
              height: logoHeight,
            ),
      actions: actions,
      centerTitle: centeredTitle,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
