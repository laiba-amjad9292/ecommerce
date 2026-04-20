import 'package:auto_size_text/auto_size_text.dart';
import 'package:ecommerce/global/others/global_functions.dart';
import 'package:ecommerce/global/widgets/something_wrong.widget.dart';
import 'package:ecommerce/modules/bottom_navbar/controllers/bottom_nav.controller.dart';
import 'package:ecommerce/modules/home/screens/home.screen.dart';
import 'package:ecommerce/services/user_manager.service.dart';
import 'package:ecommerce/utils/constants/app_colors.util.dart';
import 'package:ecommerce/utils/extensions/size_extension.util.dart';
import 'package:ecommerce/utils/theme/text_styles.util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BottomNavigationScreen extends StatefulWidget {
  bool? fromLogin;
  BottomNavigationScreen({super.key, this.fromLogin = true});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends State<BottomNavigationScreen>
    with SingleTickerProviderStateMixin {
  var controller = Get.put(BottomNavigationController());
  // var myListingsController = Get.put(MyShopsAndListingsController());
  // var favListingsController = Get.put(FavListingsController());

  // var user = Get.put(OrderController());

  @override
  void initState() {
    if (widget.fromLogin == true) {
      controller.changeTab(0);
    }
    super.initState();
    // controller.animationController =
    //     AnimationController(vsync: this, duration: Duration(milliseconds: 250));
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BottomNavigationController>(
      init: BottomNavigationController(),
      builder: (value) {
        return BottomScreen(value);
      },
    );
  }

  Widget BottomScreen(BottomNavigationController value) {
    return Scaffold(
      // backgroundColor: AppColors.primary,
      body: SafeArea(
        top: false,
        child: IndexedStack(
          index: value.currentIndex,
          children: [
            Visibility(
              maintainState: true,
              visible: value.currentIndex == 0,
              child: HomeScreen(),
            ),
            Visibility(
              maintainState: true,
              visible: value.currentIndex == 1,
              // child: const ChatScreen(),
              child: HomeScreen(),
            ),
            Visibility(
              maintainState: false,
              visible: value.currentIndex == 2,
              // child: MyShopsScreen(),
              child: HomeScreen(),
            ),
            Visibility(
              maintainState: false,
              visible: value.currentIndex == 3,
              // child: FavListingsScreen(),
              child: HomeScreen(),
            ),
            Visibility(
              maintainState: false,
              visible: value.currentIndex == 4,
              // child: const ProfileScreen(),
              child: HomeScreen(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Directionality(
              textDirection: TextDirection.ltr,
              child: SafeArea(
                top: false,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  decoration: BoxDecoration(
                    color: AppColors.scaffoldColor,
                    border: Border(
                      top: BorderSide(
                        color: AppColors.primary.withOpacity(0.4),
                      ),
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.disabledColor.withOpacity(0.1),
                        offset: const Offset(0, -12),
                        spreadRadius: 4,
                        blurRadius: 40,
                      ),
                    ],
                  ),
                  height: 60.h,
                  child: SafeArea(
                    top: false,
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              value.changeTab(0);
                            },
                            child: Container(
                              color: Colors.transparent,
                              alignment: Alignment.center,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    'assets/icons/ic_home.png',
                                    height: 22,
                                    color: _iconColor(0, value),
                                  ),
                                  2.hp,
                                  AutoSizeText(
                                    "home".tr,
                                    style: bottomNavTextStyle(0, value),
                                    maxLines: 1,
                                    minFontSize: 9,
                                  ),
                                  bottomNavDot(0, value),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              if (UserManager.instance.islogin == false) {
                                GlobalFunctions.showBottomSheet(
                                  SomethingWentWrong(
                                    message: "Please_login_to_see_chats".tr,
                                    showAuthButtons: true,
                                  ),
                                );
                                return;
                              }
                              value.changeTab(1);
                            },
                            child: Container(
                              color: Colors.transparent,
                              alignment: Alignment.center,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/icons/ic_chat.png",
                                    height: 24,
                                    color: _iconColor(1, value),
                                  ),
                                  2.hp,
                                  AutoSizeText(
                                    "chats".tr,
                                    style: bottomNavTextStyle(1, value),
                                    maxLines: 1,
                                    minFontSize: 9,
                                  ),
                                  bottomNavDot(1, value),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              if (UserManager.instance.islogin == false) {
                                GlobalFunctions.showBottomSheet(
                                  SomethingWentWrong(
                                    message:
                                        "Please_login_to_see_your_listing".tr,
                                    showAuthButtons: true,
                                  ),
                                );
                                return;
                              }
                              value.changeTab(2);
                            },
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/icons/ic_products.png',
                                  height: 24,
                                  color: _iconColor(2, value),
                                ),
                                2.hp,
                                AutoSizeText(
                                  "shops".tr,
                                  style: bottomNavTextStyle(2, value),
                                  maxLines: 1,
                                  minFontSize: 9,
                                ),
                                bottomNavDot(2, value),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              if (UserManager.instance.islogin == false) {
                                GlobalFunctions.showBottomSheet(
                                  SomethingWentWrong(
                                    message:
                                        "Please_login_to_see_your_listing".tr,
                                    showAuthButtons: true,
                                  ),
                                );
                                return;
                              }
                              value.changeTab(3);
                            },
                            child: Container(
                              color: Colors.transparent,
                              alignment: Alignment.center,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    'assets/icons/ic_heart.png',
                                    height: 24,
                                    color: _iconColor(3, value),
                                  ),
                                  2.hp,
                                  AutoSizeText(
                                    "favourite".tr,
                                    style: bottomNavTextStyle(3, value),
                                    maxLines: 1,
                                    minFontSize: 9,
                                  ),
                                  bottomNavDot(3, value),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              if (UserManager.instance.islogin == false) {
                                GlobalFunctions.showBottomSheet(
                                  SomethingWentWrong(
                                    message:
                                        "Please_login_to_see_your_listing".tr,
                                    showAuthButtons: true,
                                  ),
                                );
                                return;
                              }
                              value.changeTab(4);
                            },
                            child: Container(
                              color: Colors.transparent,
                              alignment: Alignment.center,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    'assets/icons/ic_profile.png',
                                    height: 24,
                                    color: _iconColor(4, value),
                                  ),
                                  2.hp,
                                  AutoSizeText(
                                    "profile".tr,
                                    style: bottomNavTextStyle(4, value),
                                    maxLines: 1,
                                    minFontSize: 9,
                                  ),
                                  bottomNavDot(4, value),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _iconColor(int index, BottomNavigationController value) =>
      controller.currentIndex != index
          ? AppColors.disabledColor
          : AppColors.primary;

  TextStyle bottomNavTextStyle(
    int index,
    BottomNavigationController value, {
    bool isShopIcon = false,
  }) {
    return styleRegular(size: 10, color: _iconColor(index, value)).copyWith(
      fontWeight:
          value.currentIndex == index ? FontWeight.bold : FontWeight.normal,
    );
  }

  Widget bottomNavDot(int index, BottomNavigationController value) {
    return value.currentIndex == index
        ? Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Container(
            width: 4,
            height: 4,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
          ),
        )
        : const SizedBox.shrink();
  }
}
