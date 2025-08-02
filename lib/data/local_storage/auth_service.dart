import 'dart:convert';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../presentation/route/app_routes.dart';

class AuthService extends GetxService {
  static final AuthService _instance = AuthService._internal();

  // Private named constructor
  AuthService._internal() {
    _box = GetStorage(); // Initialize storage
  }

  // Singleton accessor
  static AuthService get instance => _instance;

  // Factory constructor returning the single instance
  factory AuthService() => _instance;

  static bool isLoggedIn = false;
  // final Rx<UserProfileModel> currentUser = UserProfileModel().obs; // Corrected Rx<User> syntax
  final RxString apiToken = "".obs; // Using RxString for reactive token
  late final GetStorage _box; // Initialized in constructor

  Future<AuthService> init() async {
    print("Initializing AuthService...");
    // currentUser.listen((UserProfileModel result) {});
    await getCurrentUser();
    return this;
  }

  // Fetches the current user and token from local storage
  Future<void> getCurrentUser() async {
    apiToken.value = _box.read('token') ?? "";
    if (_box.hasData('user')) {
      // final userJson = await _box.read('user');
      // currentUser.value = UserProfileModel.fromJson(jsonDecode(userJson));
      isLoggedIn = true;
    } else {
      // currentUser.value = UserProfileModel(); // No user found, set default
      isLoggedIn = false;
    }
    print("Is LOGED IN $isLoggedIn");
  }

//   // Set and save API token
//   void setToken(String token) {
//     _box.write('token', token);
//     apiToken.value = token;
//   }

//   // Set and save current user
//   void setCurrentUser(String userJson) {
//     isLoggedIn = true;
//     _box.write('user', userJson);
//     currentUser.value = UserProfileModel.fromJson(jsonDecode(userJson)); // Optionally update currentUser
//   }

//   // Optional method to log out user by clearing all relevant data
//    logout() {
//     _box.remove('token');
//     _box.remove('user');
//     apiToken.value = "";
//     currentUser.value = UserProfileModel();
//     isLoggedIn = false;
//     // clearUserInfo();
//     Get.offAllNamed(AppRoutes.login);
//   }
// }
// clearUserInfo()async{
//   SharedPreferences pref=await SharedPreferences.getInstance();
//   return{
//     pref.remove('userName'),
//     pref.remove('password'),
//     pref.remove('fingerprintEnabled'),
//   };
}
