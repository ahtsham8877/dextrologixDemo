import 'dart:ui';

/*import 'package:get/get.dart';

class LanguageController extends GetxController {
  void switchLanguage(String langCode) {
    var locale = Locale(langCode);
    Get.updateLocale(locale);
  }
}*/
import 'package:get/get.dart';

class LanguageController extends GetxController {
  // Track the current language
  RxString currentLanguage = 'en'.obs;

  // Toggle language between English and Urdu
  void toggleLanguage() {
    if (currentLanguage.value == 'en') {
      currentLanguage.value = 'ur';
      Get.updateLocale(Locale('ur'));
    } else {
      currentLanguage.value = 'en';
      Get.updateLocale(Locale('en'));
    }
  }
}
