import 'package:assignment_facebook/core/styles/app_asset.dart';
import 'package:assignment_facebook/feature/home/widget/create_post_itm.dart';
import 'package:assignment_facebook/feature/home/widget/create_story_widget.dart';
import 'package:assignment_facebook/feature/home/widget/post_widget.dart';
import 'package:assignment_facebook/feature/home/widget/story_widget.dart';
import 'package:flutter/material.dart';
// متنساش تعمل import لملف PostWidget وكروت الـ Story لو هما في ملفات تانية

class HomeWidget extends StatelessWidget {
  const HomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const CreatePostItm(),
        const Divider(height: 1),
        SizedBox(
          height: 220,
          
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(12),
            itemCount: 5,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) =>
                index == 0 ? const CreateStoryCard() : const StoryCard(),
          ),
        ),
         const Divider(thickness: 6, color: Color(0xFFE6E6E6)),
        const PostWidget(name: 'Route', time: '8h', image: AppAsset.post),
        const Divider(thickness: 6, color: Color(0xFFE6E6E6)),
        const PostWidget(name: 'Route', time: '10h', image: AppAsset.post),
      ],
    );
  }
}