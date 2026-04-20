import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ShopsController myShopController = Get.put(ShopsController());
  // var scrollController = ScrollController();
  // LocationController locationController = Get.find<LocationController>();

  // @override
  // void initState() {
  //   // TODO: implement initState
  //   myShopController.getShops("");
  //   locationController.getLocation();
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, // transparent or any color
        statusBarIconBrightness: Brightness.dark, // dark icons
        statusBarBrightness: Brightness.light, // iOS ke liye
      ),
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("home_screen"),
                // 16.hp,
                // Row(
                //   children: [
                //     ClipOval(
                //       child: Image.asset(
                //         "assets/images/shopping.png",
                //         width: 70.w,
                //         height: 70.w,
                //         fit: BoxFit.cover,
                //       ),
                //     ),
                //     const Spacer(),
                //     IconButton(
                //       color: AppColors.primary,
                //       onPressed: () {
                //         Get.to(() => const NotificationsScreen());
                //       },
                //       icon: Image.asset(
                //         'assets/icons/ic_notification.png',
                //         width: 25,
                //         color: AppColors.disabledColor,
                //       ),
                //     ),
                //   ],
                // ),
                // 5.hp,
                // if (UserManager.instance.name?.isNotEmpty == true) ...[
                //   Row(
                //     children: [
                //       Text(
                //         "hello".tr,
                //         style:
                //             stylew400(size: 16, color: AppColors.color98A2B3),
                //       ),
                //       5.wp,
                //       Expanded(
                //         child: Text(
                //           "${UserManager.instance.name?.capitalizeFirst}",
                //           style:
                //               stylew600(size: 18, color: AppColors.color475467),
                //         ),
                //       ),
                //     ],
                //   ),
                // ],
                // // CustomTextField(
                // //   hintText: "PLZ oder Ort eingeben".tr,
                // //   keyName: "",
                // //   onChanged: (value) {
                // //     myShopController.getShops(value ?? "");
                // //   },
                // // ),
                // // 10.hp,
                // // location print krwnai hia
                // GetBuilder<LocationController>(
                //   builder: (logic) {
                //     return Directionality(
                //       textDirection: TextDirection.ltr,
                //       child: Text(
                //         logic.location.isNotEmpty ? logic.location : "",
                //         style: stylew500(size: 14, color: AppColors.colorA8A8A8),
                //       ),
                //     );
                //   },
                // ),

                // GetBuilder<LocationController>(builder: (logic) {
                //   return GlobalFunctions.buildMap(
                //       logic.latLng.latitude, logic.latLng.longitude, onTap: () {
                //     Get.to(
                //       () => PickLocationPage(
                //         initialLocation: logic.latLng,
                //         onSubmit: (String? address, LatLng latlang) {
                //           logic.latLng = latlang;
                //           logic.location = address ?? "";
                //           logic.update();
                //         },
                //       ),
                //     );
                //   });
                // }),
                // 10.hp,
                // Text("Sections".tr,
                //     style: stylew700(
                //       size: 22,
                //     )),

                // 5.hp,
                // GridView.builder(
                //   itemCount: 12,
                //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                //     crossAxisCount: 3,
                //     crossAxisSpacing: 10,
                //     mainAxisSpacing: 10,
                //     childAspectRatio: 1.0,
                //   ),
                //   shrinkWrap: true,
                //   physics: const NeverScrollableScrollPhysics(),
                //   itemBuilder: (context, index) {
                //     final section = sectionListing[index];
                //     return SectionCard(
                //       icon: section.icon,
                //       name: section.name,
                //       onTap: () {
                //         final displayName = section.name.translations[
                //                 UserManager.instance.currentLang] ??
                //             "";
                //         final queryName = section.name.translations["en"] ?? "";

                //         Get.to(() => FilteredShopScreen(
                //               displayName: displayName,
                //               queryName: queryName,
                //             ));
                //       },
                //     );
                //   },
                // ),
                // 10.hp,
                // // GetBuilder<ShopsController>(
                // //   builder: (logic) {
                // //     return RefreshIndicator(
                // //       onRefresh: () async => logic.getShops(""),
                // //       child: Column(
                // //         crossAxisAlignment: CrossAxisAlignment.start,
                // //         children: [
                // //           16.hp,
                // //           if (logic.searchResults == null)
                // //             GlobalFunctions.showLoading()
                // //           else if (logic.searchResults!.isEmpty)
                // //             NoItemFound(heading: "No_Listings_Found".tr)
                // //           else
                // //             SizedBox(
                // //               height: MediaQuery.of(context).size.height *
                // //                   0.6, // Adjust height
                // //               child: ListView.builder(
                // //                 controller: scrollController,
                // //                 physics: const AlwaysScrollableScrollPhysics(),
                // //                 itemCount: logic.searchResults!.length,
                // //                 itemBuilder: (context, index) {
                // //                   final shop = logic.searchResults![index];
                // //                   return Padding(
                // //                     padding: const EdgeInsets.only(bottom: 16.0),
                // //                     child: ShopTile(shop: shop),
                // //                   );
                // //                 },
                // //               ),
                // //             ),
                // //           if (logic.hasMore)
                // //             Padding(
                // //               padding: const EdgeInsets.all(8.0),
                // //               child: GlobalFunctions.showLoading(),
                // //             ),
                // //         ],
                // //       ),
                // //     );
                // //   },
                // // ),
                // // 50.hp
              ],
            ),
          ),
        ),
      ),
    );
  }
}
