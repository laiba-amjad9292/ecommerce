import 'dart:io';

import 'package:ecommerce/global/widgets/button.widget.dart';
import 'package:ecommerce/global/widgets/checkbox.widget.dart';
import 'package:ecommerce/global/widgets/textfield.widget.dart';
import 'package:ecommerce/modules/auth/controllers/auth.controller.dart';
import 'package:ecommerce/modules/auth/screens/TermsScreen.dart';
import 'package:ecommerce/modules/auth/screens/login.screen.dart';
import 'package:ecommerce/utils/constants/app_colors.util.dart';
import 'package:ecommerce/utils/extensions/size_extension.util.dart';
import 'package:ecommerce/utils/helpers/textfield_validators.util.dart';
import 'package:ecommerce/utils/theme/text_styles.util.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  SignUpController signupController = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignUpController>(
      builder: (logic) {
        return FormBuilder(
          key: logic.signupInitialKey,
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
                      Text('signup'.tr, style: stylew700(size: 28)),
                      8.hp,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              "Pease_enter_your_details_to_create_an_account"
                                  .tr,
                              style: stylew400(
                                size: 14,
                                color: AppColors.color475467,
                              ),
                            ),
                          ),
                        ],
                      ),
                      30.hp,
                      CustomTextField(
                        validator: ValidatorUtils.req,
                        heading: "full_name".tr,
                        hintText: 'enter_full_name'.tr,
                        keyName: 'name',
                        isRequired: true,
                        prefixIcon: const Icon(Icons.person),
                      ),
                      16.hp,
                      CustomTextField(
                        validator: ValidatorUtils.req,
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
                      16.hp,
                      CustomTextField(
                        heading: "confirm_password".tr,
                        hintText: 'confirm_your_password'.tr,
                        keyName: 'confirmPassword',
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
                          if (val !=
                              logic.signupInitialKey.currentState?.getRawValue(
                                'password',
                              )) {
                            return 'password_does_not_match'.tr;
                          }

                          return null;
                        },
                      ),
                      16.hp,
                      FormBuilderField<bool?>(
                        name: 'terms',
                        validator: (value) {
                          if (value == false || value == null) {
                            return 'you_need_to_agree_to_our_terms_and_condition'
                                .tr;
                          }
                          return null;
                        },
                        autovalidateMode: AutovalidateMode.always,
                        builder: (field) {
                          return InputDecorator(
                            decoration: customInputDecoration(
                              field.errorText ?? '',
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: CheckBoxNew(
                                    value: logic.terms,
                                    hasError: field.hasError,
                                    onChanged: (val) {
                                      logic.changeTerms(val);
                                      field.didChange(val);
                                    },
                                    isDisabled: false,
                                  ),
                                ),
                                8.wp,
                                Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      text: 'selecting_term_policy'.tr,
                                      style: styleRegular(
                                        size: 14,
                                        color: AppColors.color667085,
                                      ),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: 'terms_of_use'.tr,
                                          style: stylew500(
                                            size: 14,
                                            color: AppColors.primary,
                                          ),
                                          recognizer:
                                              TapGestureRecognizer()
                                                ..onTap = () {
                                                  Get.to(Termsscreen());
                                                },
                                        ),
                                        TextSpan(text: 'and'.tr),
                                        TextSpan(
                                          text: 'privacy_policy'.tr,
                                          style: stylew500(
                                            size: 14,
                                            color: AppColors.primary,
                                          ),
                                          recognizer:
                                              TapGestureRecognizer()
                                                ..onTap = () {
                                                  Get.to(() => Termsscreen());
                                                },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      30.hp,
                      AppButton(
                        title: "create_account".tr,
                        onTap: () {
                          logic.handleSignup();
                        },
                      ),
                      16.hp,
                      Center(
                        child: Text(
                          'or'.tr,
                          style: stylew400(
                            size: 14,
                            color: AppColors.color9A99AC,
                          ),
                        ),
                      ),
                      16.hp,
                      AppButton(
                        title: "login".tr,
                        color: AppColors.ColorF2F4F7,
                        fontColor: AppColors.Color1D2939,
                        borderSide: const BorderSide(
                          color: AppColors.ColorEAECF0,
                        ),
                        onTap: () {
                          Get.off(() => LoginScreen());
                        },
                      ),
                      10.hp,
                      Row(
                        children: [
                          // if (Platform.isAndroid) ...[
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
                          // ],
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
