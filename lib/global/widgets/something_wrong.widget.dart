import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ecommerce/global/widgets/button.widget.dart';
import 'package:ecommerce/utils/constants/app_colors.util.dart';
import 'package:ecommerce/utils/extensions/size_extension.util.dart';
import 'package:ecommerce/utils/theme/text_styles.util.dart';

class SomethingWentWrong extends StatelessWidget {
  final String message;
  final bool? showAuthButtons;

  const SomethingWentWrong({
    Key? key,
    this.message = 'Something went wrong',
    this.showAuthButtons,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline,
              color: AppColors.colorA8A8A8,
              size: 64,
            ),
            16.hp,
            Text(
              message,
              style: stylew400(size: 16, color: AppColors.color9A99AC),
              textAlign: TextAlign.center,
            ),
            24.hp,
            if (showAuthButtons == true) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: AppButton(
                      title: "login".tr,
                      color: AppColors.secondary,
                      onTap: () {
                        // Get.to(() => LoginScreen());
                      },
                    ),
                  ),
                  10.wp,
                  Expanded(
                    child: AppButton(
                      title: "signup".tr,
                      onTap: () {
                        // Get.to(() => SignupScreen());
                      },
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
