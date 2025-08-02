import 'package:dextrologix_demo/app/config/api_urls.dart';
import 'package:dextrologix_demo/data/api_provider/api_provider.dart';
import 'package:dextrologix_demo/presentation/model/post_model.dart';

class HomeRepository {
  final ApiManager _apiManager = ApiManager();

  HomeRepository._privateConstructor();
  static final HomeRepository _instance = HomeRepository._privateConstructor();
  static HomeRepository get instance => _instance;

  Future<dynamic> getPosts() async {
    return await _apiManager.requestHttpAPi(ApiUrls.posts,
        method: APIMethod.get);
  }

  Future<dynamic> createPost(PostModel post) async {
    return await _apiManager.requestHttpAPi(ApiUrls.posts,
        method: APIMethod.post, data: post.toJson(), isFormData: false);
  }

  Future<dynamic> updatePost(PostModel post) async {
    return await _apiManager.requestHttpAPi("${ApiUrls.posts}/${post.id}",
        method: APIMethod.put, data: post.toJson(), isFormData: false);
  }

  Future<bool> deletePost(PostModel post) async {
    final result = await _apiManager.requestHttpAPi(
        "${ApiUrls.posts}/${post.id}",
        method: APIMethod.delete,
        isFormData: false,
        isAuthenticated: false);
    return result == true;
  }
}
