// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:ecommerce/services/user_manager.service.dart';
// import 'package:ecommerce/utils/constants/app_colors.util.dart';
// import 'package:ecommerce/utils/extensions/size_extension.util.dart';
// import 'package:ecommerce/utils/helpers/hexcolor.util.dart';
// import 'package:ecommerce/utils/theme/text_styles.util.dart';

// Directionality languageButton({
//   Color bgColor =
//       AppColors.ColorD0D5DD, // Default background color for the popup menu
//   Color textColor =
//       AppColors.color475467, // Default text color for the items and icon
// }) {
//   return Directionality(
//     textDirection: TextDirection.ltr,
//     child: PopupMenuButton(
//       shadowColor: AppColors.ClrF9F9FF,
//       color: bgColor,
//       elevation: 0,
//       constraints: const BoxConstraints(maxWidth: 160),
//       surfaceTintColor: AppColors.primary,
//       splashRadius: 1,
//       icon: GetBuilder<UserManager>(
//         id: 'lang',
//         builder: (logic) {
//           String langText;
//           if (logic.currentLang == 'de') {
//             langText = 'DEU';
//           } else if (logic.currentLang == 'ar') {
//             langText = 'العربية';
//           } else {
//             langText = 'ENG';
//           }
//           return Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Image.asset(
//                 'assets/icons/global.png',
//                 height: 20,
//                 color: textColor,
//               ),
//               8.wp,
//               Text(
//                 langText,
//                 style: stylew500(
//                   color: textColor,
//                 ),
//               ),
//               8.wp,
//             ],
//           );
//         },
//       ),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(7),
//       ),
//       position: PopupMenuPosition.under,
//       onSelected: (value) {
//         UserManager.instance.changeLanguage(value);
//       },
//       itemBuilder: (BuildContext bc) {
//         return [
//           PopupMenuItem(
//             value: 'en',
//             child: Row(
//               children: [
//                 Image.asset(
//                   'assets/icons/us_flag.png',
//                   height: 20,
//                   width: 20,
//                 ),
//                 12.wp,
//                 Expanded(
//                   child: Text(
//                     'English (US)',
//                     style: stylew400(
//                       size: 14,
//                       color: textColor,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           PopupMenuItem(
//             value: 'de',
//             child: Row(
//               children: [
//                 Image.asset(
//                   'assets/icons/de_flag.png',
//                   height: 20,
//                   width: 20,
//                 ),
//                 12.wp,
//                 Expanded(
//                   child: Text(
//                     'Deutsch',
//                     style: stylew400(
//                       size: 14,
//                       color: textColor,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           PopupMenuItem(
//             value: 'ar',
//             child: Row(
//               children: [
//                 Image.asset(
//                   'assets/icons/Syria_flag.png', // You can add a specific Arabic flag icon if available
//                   height: 20,
//                   width: 20,
//                 ),
//                 12.wp,
//                 Expanded(
//                   child: Text(
//                     'العربية',
//                     style: stylew400(
//                       size: 14,
//                       color: textColor,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ];
//       },
//     ),
//   );
// }
