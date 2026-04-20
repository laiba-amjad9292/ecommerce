import 'dart:io';

import 'package:ecommerce/global/widgets/button.widget.dart';
import 'package:ecommerce/global/widgets/textfield.widget.dart';
import 'package:ecommerce/modules/auth/controllers/auth.controller.dart';
import 'package:ecommerce/modules/auth/screens/forgot_password.screen.dart';
import 'package:ecommerce/modules/auth/screens/signup.screen.dart';
import 'package:ecommerce/utils/constants/app_colors.util.dart';
import 'package:ecommerce/utils/extensions/size_extension.util.dart';
import 'package:ecommerce/utils/helpers/textfield_validators.util.dart';
import 'package:ecommerce/utils/theme/text_styles.util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  SignUpController signupController = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignUpController>(
      builder: (logic) {
        return FormBuilder(
          key: logic.loginInitialKey,
          child: Scaffold(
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
                      Text('login'.tr, style: stylew700(size: 28)),
                      8.hp,
                      Text(
                        "please_login_to_your_account".tr,
                        style: stylew400(
                          size: 14,
                          color: AppColors.color475467,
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
                      16.hp,
                      CustomTextField(
                        heading: "password".tr,
                        hintText: 'enter_password'.tr,
                        keyName: 'password',
                        isRequired: true,
                        isPasswordField: true,
                        prefixIcon: const Icon(Icons.lock),
                        validator: (val) {
                          if (val.toString().trim() == "" || val == null) {
                            return 'this_field_is_required'.tr;
                          }
                          if (val.toString().trim().length < 6) {
                            return 'password_must_be_of_6_characters'.tr;
                          }
                          return null;
                        },
                      ),
                      10.hp,
                      GestureDetector(
                        onTap: () {
                          Get.to(() => ForgotPasswordScreen());
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "forgot_password".tr,
                              style: stylew400(
                                size: 12,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      10.hp,
                      AppButton(
                        title: "login".tr,
                        onTap: () {
                          logic.handleLogin();
                        },
                      ),
                      16.hp,
                      Center(
                        child: Text(
                          "or".tr,
                          style: stylew400(
                            size: 14,
                            color: AppColors.color9A99AC,
                          ),
                        ),
                      ),
                      16.hp,
                      AppButton(
                        title: "signup".tr,
                        color: AppColors.ColorF2F4F7,
                        fontColor: AppColors.Color1D2939,
                        borderSide: const BorderSide(
                          color: AppColors.ColorEAECF0,
                        ),
                        onTap: () {
                          Get.off(() => SignupScreen());
                        },
                      ),
                      10.hp,
                      Row(
                        children: [
                          Expanded(
                            child: AppButton(
                              title: "".tr,
                              icon: Image.asset(
                                'assets/icons/ic_google.png',
                                width: 20,
                              ),
                              color: AppColors.ColorF2F4F7,
                              fontColor: AppColors.Color1D2939,
                              borderSide: const BorderSide(
                                color: AppColors.ColorEAECF0,
                              ),
                              isIconLeading: true,
                              onTap: () {
                                logic.loginWithGoogle();
                              },
                            ),
                          ),
                          if (Platform.isIOS) ...[
                            10.wp,
                            Expanded(
                              child: AppButton(
                                title: "",
                                icon: Image.asset(
                                  'assets/icons/ic_apple.png',
                                  width: 20,
                                ),
                                color: AppColors.ColorF2F4F7,
                                fontColor: AppColors.Color1D2939,
                                borderSide: const BorderSide(
                                  color: AppColors.ColorEAECF0,
                                ),
                                onTap: () {
                                  logic.loginWithApple();
                                },
                              ),
                            ),
                          ],
                        ],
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
