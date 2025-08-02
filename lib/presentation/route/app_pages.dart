import 'package:dextrologix_demo/presentation/bindings/post_binding.dart';
import 'package:dextrologix_demo/presentation/view/animation/view/animation_view.dart';
import 'package:get/get.dart';

import '../view/posts/view/posts_view.dart';
import 'app_routes.dart';

class AppPages {
  static String initialRoute = AppRoutes.postsView;
  final appPages = [
    GetPage(
      name: AppRoutes.animationView,
      page: () => AnimationScreen(),
    ),
    GetPage(
        name: AppRoutes.postsView,
        page: () => PostsView(),
        binding: PostsBinding()),
  ];
}
