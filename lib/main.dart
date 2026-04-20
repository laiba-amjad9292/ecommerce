import 'dart:math';

import 'package:ecommerce/global/widgets/error_handler.widget.dart';
import 'package:ecommerce/modules/auth/screens/login_or_signup.screen.dart';
import 'package:ecommerce/modules/bottom_navbar/screens/bottom_nav.screen.dart';
import 'package:ecommerce/services/firebase.service.dart';
import 'package:ecommerce/services/user_manager.service.dart';
import 'package:ecommerce/utils/bindings/initial_bindings.util.dart';
import 'package:ecommerce/utils/helpers/easyloading.util.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show PlatformDispatcher;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ecommerce/utils/translation/app_translation.util.dart';
import 'package:ecommerce/utils/theme/app_theme.util.dart';
import 'package:get_storage/get_storage.dart';
import 'package:overlay_support/overlay_support.dart';

Future<void> main() async {
  // WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();
  // await GetStorage.init();
  // Get.put(UserManager());

  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    EasyLoading.dismiss();
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    Future.delayed(Duration.zero, () {
      EasyLoading.dismiss();
    });
    return true;
  };

  ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
    return CustomError(errorDetails: errorDetails);
  };
  // LocalNotificationChannel.initializer();

  var user = Get.put(UserManager());
  await user.getData();
  var login = await user.isLogin();
  // log(login.toString());
  if (login) {
    Future.delayed(const Duration(seconds: 2), () {
      // FirebaseUtils.pushNotifications(false);
      UserManager.instance.getUser();
    });
  }
  EasyLoading.dismiss();

  // Get.put(LocationController());

  runApp(OverlaySupport(child: BoosterMaterialApp(login: login)));
}

class BoosterMaterialApp extends StatelessWidget {
  final bool login;

  const BoosterMaterialApp({super.key, required this.login});

  // Locale _getLocale() {
  //   final lang = LocalGetStorage.getUserLanguage();
  //   if (lang == 'ar') {
  //     return const Locale('ar');
  //   } else if (lang == 'de') {
  //     return const Locale('de');
  //   } else {
  //     return const Locale('en');
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          FocusScopeNode currentFocus = FocusScope.of(context);

          if (!currentFocus.hasPrimaryFocus &&
              currentFocus.focusedChild != null) {
            FocusManager.instance.primaryFocus?.unfocus();
          }
        },
        child: GetMaterialApp(
          title: 'Shop finder',
          themeMode: ThemeMode.light,
          theme: AppTheme.lightTheme(),
          translations: AppTranslations(), // Your translations
          locale: const Locale('en', 'US'),
          fallbackLocale: const Locale('en', 'US'), // Fallback locale
          // Add the localizations delegates
          localizationsDelegates: const [
            // GlobalMaterialLocalizations.delegate,
            // GlobalWidgetsLocalizations.delegate,
            // GlobalCupertinoLocalizations.delegate,
          ],

          // Define supported locales
          supportedLocales: const [
            Locale('en', 'US'), // English
            Locale('de', 'DE'), // German
            Locale('ar', 'SA'), // Arabic
          ],
          defaultTransition: Transition.cupertino,
          debugShowCheckedModeBanner: false,
          initialBinding: InitialBinding(),
          // home:
          //     login ? BottomNavigationScreen() : const LoginOrSignupScreen(),
          home: const LoginOrSignupScreen(),
        ),
        // Duplicate _getLocale() removed. The correct method is already defined above.
      ),
    );
  }
}
