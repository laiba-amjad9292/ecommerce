import 'package:ecommerce/global/widgets/appbar/appbar.widget.dart';
import 'package:ecommerce/global/widgets/button.widget.dart';
import 'package:ecommerce/utils/constants/app_colors.util.dart';
import 'package:ecommerce/utils/theme/text_styles.util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Termsscreen extends StatelessWidget {
  const Termsscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String privacyPolicyText =
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec vel sapien eget nunc efficitur efficitur. Sed at felis a enim efficitur commodo. Curabitur ac ligula a nisl convallis tincidunt. In hac habitasse platea dictumst. Proin ut odio sed metus efficitur fermentum. Nulla facilisi. Donec in nunc nec nisi convallis tincidunt. Suspendisse potenti. Phasellus ac velit a justo efficitur bibendum";

    return Scaffold(
      appBar: CustomAppBar(
        title: "privacy_policy".tr,
        appBarColor: AppColors.primary,
        titleColor: AppColors.white,
        centeredTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(privacyPolicyText, style: styleRegular()),
              SizedBox(height: 16.h),
              AppButton(
                title: "OK".tr,
                onTap: () {
                  Get.back();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
