
import 'package:assignment_facebook/core/styles/app_asset.dart';
import 'package:assignment_facebook/core/styles/app_color.dart';
import 'package:flutter/material.dart';

class CreateStoryCard extends StatelessWidget {
  const CreateStoryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color:AppColors.whiteColor),
      ),
      child: Column(
        children: [
          Expanded(
            child: Stack(
              alignment: Alignment.bottomCenter,
              
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.asset(AppAsset.messi)
                  ),
                ),
                Positioned(
                  bottom: -10,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child:  CircleAvatar(
                      radius: 12,
                      backgroundColor:AppColors.whiteColor ,
                      child: Icon(Icons.add, size: 16, color: AppColors.blackColors),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Text(
              'Create a\nStory',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
