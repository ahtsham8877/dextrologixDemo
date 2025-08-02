import 'package:dextrologix_demo/app_controllers.dart';
import 'package:dextrologix_demo/domain/repository/home_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../app/app_constant/app_colors.dart';
import '../../../global_widget/custom_button.dart';
import '../../../global_widget/custom_text_field.dart';
import '../../../model/post_model.dart';

void showPostDialog(BuildContext context, PostModel? post) {
  final isUpdate = post != null;
  final titleController = TextEditingController(text: post?.title ?? '');
  final bodyController = TextEditingController(text: post?.body ?? '');

  showDialog(
    context: context,
    builder: (_) {
      return AlertDialog(
        title: Text(isUpdate ? "Update Post" : "Create Post"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextFormField(
              controller: titleController,
              labelText: "Title",
              bottomPadding: 0,
            ),
            CustomTextFormField(
              controller: bodyController,
              maxLine: 3,
              labelText: "Body",
              bottomPadding: 0,
            ),
          ],
        ),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CustomButton(
            width: 100,
            height: 40,
            hasShadow: false,
            color: AppColors.kPrimary,
            text: Text(
              isUpdate ? "Update" : "Create",
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: AppColors.kWhite,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            onPressed: () {
              if (isUpdate) {
                postsController.updatePost(PostModel(
                  id: post.id,
                  title: titleController.text,
                  body: bodyController.text,
                  userId: post.userId,
                ));
              } else {
                postsController.createPost(PostModel(
                  title: titleController.text,
                  body: bodyController.text,
                  userId: 1,
                ));
              }
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}
