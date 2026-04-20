import 'package:ecommerce/global/widgets/appbar/appbar.widget.dart';
import 'package:ecommerce/global/widgets/button.widget.dart';
import 'package:ecommerce/utils/constants/app_colors.util.dart' show AppColors;
import 'package:ecommerce/utils/theme/text_styles.util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "privacy_policy".tr,
        appBarColor: AppColors.primary,
        titleColor: AppColors.white,
        centeredTitle: false,
        backButton: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text("dummyText".tr, style: styleRegular()),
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
