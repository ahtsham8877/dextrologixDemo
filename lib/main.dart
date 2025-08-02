import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:dextrologix_demo/app/app_constant/app_strings.dart';
import 'package:dextrologix_demo/presentation/route/app_pages.dart';

import 'app/app_constant/app_theme.dart';
import 'init_app_services.dart';
import 'presentation/view/animation/view/animation_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initAppServices();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: AppThemes.getTheme(Brightness.light),
      darkTheme: AppThemes.getTheme(Brightness.light),
      themeMode: ThemeMode.system,
/*      translations: AppTranslations(),
      locale: Locale('en'), // Default locale
      fallbackLocale: Locale('en'), // Fallback locale*/
      debugShowCheckedModeBanner: false,
      supportedLocales: const [
        Locale('en', ''), // Ensure only English is supported
      ],
      title: AppStrings.appName,
      initialRoute: AppPages.initialRoute,
      getPages: AppPages().appPages,
      // home: AnimationScreen(),
    );
  }
}
