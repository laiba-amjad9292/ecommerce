import 'package:flutter/material.dart';

import 'package:ecommerce/utils/constants/app_colors.util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

TextStyle stylew700({double size = 16, color}) {
  return TextStyle(
    color: color ?? AppColors.color101828,
    fontSize: size.sp,
    fontWeight: FontWeight.w700,
  );
}

TextStyle stylew600({double size = 16, color}) {
  return TextStyle(
    color: color ?? AppColors.color101828,
    fontSize: size.sp,
    fontWeight: FontWeight.w600,
  );
}

TextStyle stylew500({double size = 16, color}) {
  return TextStyle(
    color: color ?? AppColors.color101828,
    fontSize: size.sp,
    fontWeight: FontWeight.w500,
  );
}

TextStyle styleRegular({double size = 16, color}) {
  return TextStyle(
    fontFamily: "jakarta-regular",
    color: color ?? AppColors.color101828,
    fontSize: size.sp,
    fontWeight: FontWeight.normal,
  );
}

TextStyle stylew400({double size = 16, Color? color}) {
  return TextStyle(
    fontFamily: "jakarta-light",
    fontSize: size.sp,
    color: color ?? AppColors.color101828,
    fontWeight: FontWeight.w400,
  );
}
