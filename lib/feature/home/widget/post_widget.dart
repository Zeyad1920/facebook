
import 'package:assignment_facebook/core/styles/app_asset.dart';
import 'package:assignment_facebook/core/styles/app_color.dart';
import 'package:assignment_facebook/core/styles/app_textStyle.dart';
import 'package:flutter/material.dart';

class PostWidget extends StatelessWidget {
  const PostWidget({
    super.key,
    required this.name,
    required this.time,
    required this.image,
  });

  final String name;
  final String time;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor:AppColors.blueColor ,
                child: Image.asset(AppAsset.route),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name,
                        style: AppTextStyle.titleMedium.copyWith(color:AppColors.blackColors )),
                    Row(
                      children: [
                        Text(time,
                            style: AppTextStyle.bodyLarge.copyWith(fontSize: 12)),
                        const SizedBox(width: 4),
                        const Icon(Icons.public, size: 12, color:AppColors.greyColors),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.more_horiz),
            ],
          ),
        ),
        SizedBox(
          width: double.infinity,
          height: 300,
          child: Image.asset(
           image ,
            fit: BoxFit.cover,
            
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: const [
              Icon(Icons.favorite_border),
              SizedBox(width: 16),
              Icon(Icons.chat_bubble_outline),
              SizedBox(width: 16),
              Icon(Icons.send_outlined),
              Spacer(),
              Icon(Icons.bookmark_border),
            ],
          ),
        ),
      ],
    );
  }
}