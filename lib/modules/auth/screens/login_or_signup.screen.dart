import 'package:ecommerce/global/widgets/button.widget.dart';
import 'package:ecommerce/modules/auth/screens/login.screen.dart';
import 'package:ecommerce/modules/auth/screens/signup.screen.dart'
    show SignupScreen;
import 'package:ecommerce/utils/constants/app_colors.util.dart';
import 'package:ecommerce/utils/extensions/size_extension.util.dart';
import 'package:ecommerce/utils/theme/text_styles.util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LoginOrSignupScreen extends StatelessWidget {
  const LoginOrSignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                20.hp,

                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    'assets/images/shopping.png',
                    height: 300.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                // Stack(
                //   children: [

                //     Positioned(
                //       top: 16.h,
                //       right: 16.w,
                //       child: Container(
                //         decoration: BoxDecoration(
                //           color: AppColors.ColorD0D5DD.withOpacity(0.7),
                //           borderRadius: BorderRadius.circular(60),
                //         ),
                //         child: languageButton(
                //           bgColor: Colors.white,
                //           textColor: Colors.black,
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
                // 20.hp,
                Center(
                  child: Column(
                    children: [
                      Text(
                        "find_your_fav_shops".tr,
                        style: stylew700(size: 26),
                        textAlign: TextAlign.center,
                      ),
                      10.hp,
                      Text(
                        "find_your_fav_shops_subheading".tr,
                        textAlign: TextAlign.center,
                        style: stylew400(size: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                30.hp,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: AppButton(
                        title: "login".tr,
                        color: AppColors.secondary,
                        onTap: () {
                          Get.to(() => LoginScreen());
                        },
                      ),
                    ),
                    10.wp,
                    Expanded(
                      child: AppButton(
                        title: "signup".tr,
                        onTap: () {
                          Get.to(() => SignupScreen());
                        },
                      ),
                    ),
                  ],
                ),
                20.hp,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
