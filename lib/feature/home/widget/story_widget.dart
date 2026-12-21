import 'package:assignment_facebook/core/styles/app_asset.dart';
import 'package:assignment_facebook/core/styles/app_color.dart';
import 'package:flutter/material.dart';

class StoryCard extends StatelessWidget {
  const StoryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      decoration: BoxDecoration(
       image:DecorationImage(image:AssetImage(AppAsset.messi),) ,
        borderRadius: BorderRadius.circular(12),

      ),
      alignment: Alignment.topLeft,
      padding: const EdgeInsets.all(8),
      child: const CircleAvatar(
        radius: 14,
        backgroundColor: AppColors.whiteColor,
        child: Icon(Icons.person, size: 16),
      ),
    );
  }
}