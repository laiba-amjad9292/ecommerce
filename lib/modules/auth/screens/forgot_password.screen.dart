import 'package:ecommerce/global/widgets/button.widget.dart';
import 'package:ecommerce/global/widgets/textfield.widget.dart';
import 'package:ecommerce/modules/auth/controllers/auth.controller.dart';
import 'package:ecommerce/modules/auth/screens/login.screen.dart';
import 'package:ecommerce/utils/constants/app_colors.util.dart';
import 'package:ecommerce/utils/extensions/size_extension.util.dart';
import 'package:ecommerce/utils/helpers/textfield_validators.util.dart';
import 'package:ecommerce/utils/theme/text_styles.util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  SignUpController signupController = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignUpController>(
      builder: (logic) {
        return FormBuilder(
          key: logic.forgotPasswordInitialKey,
          child: Scaffold(
            bottomNavigationBar: SafeArea(
              child: Container(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppButton(
                      title: "reset_passwowrd".tr,
                      onTap: () {
                        logic.handleResetPassowrd();
                      },
                    ),
                    10.hp,
                    AppButton(
                      title: "back_to_login".tr,
                      color: AppColors.ColorF2F4F7,
                      fontColor: AppColors.Color1D2939,
                      borderSide: const BorderSide(
                        color: AppColors.ColorEAECF0,
                      ),
                      onTap: () {
                        Get.back();
                        Get.off(() => LoginScreen());
                      },
                    ),
                  ],
                ),
              ),
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      20.hp,
                      ClipOval(
                        child: Image.asset(
                          "assets/images/shopping.png",
                          width: 90.w,
                          height:
                              90.w, // Ensure height and width are equal for a perfect circle
                          fit:
                              BoxFit.cover, // Ensure the image fills the circle
                        ),
                      ),
                      20.hp,
                      Text('forgot_password'.tr, style: stylew700(size: 28)),
                      8.hp,
                      Text(
                        "forgot_password_subheading".tr,
                        style: styleRegular(
                          size: 14,
                          color: AppColors.color667085,
                        ),
                      ),
                      30.hp,
                      CustomTextField(
                        validator: ValidatorUtils.email,
                        heading: "email".tr,
                        hintText: 'enter_email'.tr,
                        keyName: 'email',
                        isRequired: true,
                        prefixIcon: const Icon(Icons.email),
                      ),
                      20.hp,
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
