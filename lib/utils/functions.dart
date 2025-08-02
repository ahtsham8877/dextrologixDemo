import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

unFocusKeyboard() {
  FocusScopeNode currentFocus = FocusScope.of(Get.context!);
  return currentFocus.unfocus();
}

formatDate(DateTime dateTime) {
  final DateFormat dateFormat = DateFormat('yyyy-MM-dd');
  return dateFormat.format(dateTime);
}
