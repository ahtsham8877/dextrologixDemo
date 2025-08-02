import 'package:dextrologix_demo/app/app_constant/app_colors.dart';
import 'package:dextrologix_demo/presentation/view/posts/controller/posts_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widget/post_dailog.dart';

class PostsView extends GetView<PostsController> {
  const PostsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Posts',
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: AppColors.kWhite),
        ),
        centerTitle: true,
        backgroundColor: AppColors.kPrimary,
      ),
      body: Obx(() {
        if (controller.productsLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: controller.postsList.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final post = controller.postsList[index];
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.title ?? 'No Title',
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      post.body ?? 'No Content',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => showPostDialog(context, post),
                        ),
                        Obx(() {
                          final isDeleting =
                              controller.loadingPosts[post.id] == true;
                          return isDeleting
                              ? const SizedBox(
                                  height: 25,
                                  width: 25,
                                  child: CircularProgressIndicator(
                                    color: AppColors.kRed,
                                  ))
                              : IconButton(
                                  icon: const Icon(Icons.delete,
                                      color: Colors.red),
                                  onPressed: () => controller.deletePost(post),
                                );
                        }),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.kPrimary,
        onPressed: () => showPostDialog(context, null),
        child: const Icon(Icons.add),
      ),
    );
  }
}
