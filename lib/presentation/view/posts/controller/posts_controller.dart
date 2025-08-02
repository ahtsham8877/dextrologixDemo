import 'dart:convert';
import 'package:dextrologix_demo/domain/repository/home_repository.dart';
import 'package:dextrologix_demo/presentation/model/post_model.dart';
import 'package:get/get.dart';

class PostsController extends GetxController {
  static PostsController instance = Get.find();
  final productsLoading = false.obs;
  final postsList = <PostModel>[].obs;
  final loadingPosts = <int, bool>{}.obs;

  @override
  void onInit() {
    fetchPosts();
    super.onInit();
  }

  Future<void> fetchPosts() async {
    productsLoading.value = true;
    final response = await HomeRepository.instance.getPosts();
    if (response != null) {
      try {
        final data = jsonDecode(response);
        postsList.value = List<PostModel>.from(
          data.map((x) => PostModel.fromJson(x)),
        );
        print("Fetched Posts: $data");
      } catch (e) {
        print("Error decoding posts: $e");
      }
    } else {
      print("Failed to fetch Posts");
    }
    productsLoading.value = false;
  }

  Future<void> createPost(PostModel post) async {
    productsLoading.value = true;
    final response = await HomeRepository.instance.createPost(post);
    if (response != null) {
      try {
        final data = jsonDecode(response);
        postsList.insert(0, PostModel.fromJson(data));
      } catch (e) {
        print("Error decoding created post: $e");
      }
    }
    productsLoading.value = false;
  }

  Future<void> updatePost(PostModel post) async {
    productsLoading.value = true;
    final response = await HomeRepository.instance.updatePost(post);
    if (response != null) {
      try {
        final data = jsonDecode(response);
        final index = postsList.indexWhere((e) => e.id == post.id);
        if (index != -1) postsList[index] = PostModel.fromJson(data);
      } catch (e) {
        print("Error decoding updated post: $e");
      }
    }
    productsLoading.value = false;
  }

  Future<void> deletePost(PostModel post) async {
    loadingPosts[post.id!] = true;
    update();

    final result = await HomeRepository.instance.deletePost(post);

    print("show here deleted item  $result show here id ${post.id}");
    if (result) {
      postsList.removeWhere((e) => e.id == post.id);
    }
    fetchPosts();
    loadingPosts.remove(post.id);
    update();
  }
}
