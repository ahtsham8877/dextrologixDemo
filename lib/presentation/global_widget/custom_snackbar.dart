import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../app/app_constant/app_colors.dart';




successSnackBar({required String title, required String message}) {
  return Get.snackbar(title, message,
      backgroundColor: AppColors.kIndicator3,
      colorText: Colors.white,
      duration: const Duration(seconds: 2));
}

failedSnackBar({ String? title, required String message}) {
  return Get.snackbar(title??'Error Occurred', message,
      backgroundColor: AppColors.kRed,
      colorText: Colors.white,
      duration: const Duration(seconds: 2));
}


