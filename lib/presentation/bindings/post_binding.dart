import 'package:get/get.dart';
import '../view/posts/controller/posts_controller.dart';

class PostsBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => PostsController());
  }
}
