// import 'dart:developer';

// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:ecommerce/global/models/action_picker.model.dart';
// import 'package:ecommerce/global/models/select_sheet.model.dart';
// import 'package:ecommerce/global/models/translations.model.dart';
// import 'package:ecommerce/global/widgets/bottomsheet.widget.dart';
// import 'package:ecommerce/global/widgets/button.widget.dart';
// import 'package:ecommerce/global/widgets/custom_network_image.widget.dart';
// import 'package:ecommerce/services/user_manager.service.dart';
// import 'package:ecommerce/utils/constants/app_colors.util.dart';
// import 'package:ecommerce/utils/constants/app_enums.util.dart';
// import 'package:ecommerce/utils/extensions/size_extension.util.dart';

// class OpenSelectSheet<T> {
//   Widget? icon(SelectSheetClass s) {
//     if (s.iconType == SheetIconType.asset) {
//       return Image.asset(
//         s.iconURL ?? '',
//         height: 25,
//         color: AppColors.primary,
//       );
//     } else if (s.iconType == SheetIconType.svg) {
//       log(s.iconURL ?? '');
//       return ClipRRect(
//         borderRadius: BorderRadius.circular(4),
//         child: SvgPicture.asset(
//           s.iconURL ?? '',
//           height: 25,
//           width: 25,
//         ),
//       );
//     } else if (s.iconType == SheetIconType.network) {
//       return NetworkImageCustom(
//         image: s.iconURL ?? '',
//         height: 50,
//         width: 50,
//       );
//     }
//     return null;
//   }

//   Future<T?> showSelectSheet({
//     required List<Tr> items,
//     required Tr? currentItem,
//     int skip = 0,
//   }) async {
//     return await Get.bottomSheet(
//       ReusableBottomSheet(
//           body: Column(
//         children: [
//           20.hp,
//           ...List.generate(
//               items.length - skip,
//               (index) => ListTile(
//                   onTap: () => Get.back(result: items[index + skip]),
//                   title: Text(items[index + skip]
//                           .translations[UserManager.instance.currentLang] ??
//                       ""))),
//           24.hp,
//           AppButton(
//             title: "cancel".tr,
//             color: AppColors.ColorF2F4F7,
//             fontColor: AppColors.Color1D2939,
//             borderSide: const BorderSide(color: AppColors.ColorEAECF0),
//             onTap: () {
//               Get.back();
//             },
//           ),
//           10.hp,
//         ],
//       ).paddingSymmetric(horizontal: 16)),
//       isScrollControlled: true,
//     );
//   }
// }
