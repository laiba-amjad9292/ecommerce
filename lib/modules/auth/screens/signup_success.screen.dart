import 'package:ecommerce/global/widgets/button.widget.dart';
import 'package:ecommerce/modules/bottom_navbar/screens/bottom_nav.screen.dart';
import 'package:ecommerce/utils/constants/app_colors.util.dart';
import 'package:ecommerce/utils/extensions/size_extension.util.dart';
import 'package:ecommerce/utils/theme/text_styles.util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SignupSuccessScreen extends StatefulWidget {
  const SignupSuccessScreen({super.key});

  @override
  _SignupSuccessScreenState createState() => _SignupSuccessScreenState();
}

class _SignupSuccessScreenState extends State<SignupSuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(
                "assets/images/img_congrats.png",
                width: 160.w,
                height: 160.h,
              ),
              32.hp,
              Text(
                "account_created_successfully_heading".tr,
                textAlign: TextAlign.center,
                style: stylew600(size: 18, color: AppColors.color101828),
              ),
              8.hp,
              Text(
                'account_created_successfully_subheading'.tr,
                textAlign: TextAlign.center,
                style: stylew400(size: 14, color: AppColors.color98A2B3),
              ),
              40.hp,
              AppButton(
                onTap: () {
                  Get.offAll(() => BottomNavigationScreen());
                },
                title: 'get_started'.tr,
              ),
              const SizedBox(height: 16),
              // AppButton(
              //   onTap: () async {
              //     Get.offAll(() => BottomNavigationScreen());
              //   },
              //   title: "skip_verification".tr,
              //   disabledColor: AppColors.primary.withOpacity(0.1),
              //   disabledFontColor: AppColors.primary.withOpacity(0.6),
              //   elevation: 0,
              //   fontColor: AppColors.color2D6830,
              //   color: AppColors.colorF3FAF3,
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
