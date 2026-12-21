import 'package:assignment_facebook/core/styles/app_asset.dart';
import 'package:assignment_facebook/core/styles/app_color.dart';
import 'package:assignment_facebook/core/styles/app_textStyle.dart';
import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({
    super.key,
  });

  // 2. تحديد الارتفاع الكلي (ارتفاع الـ AppBar + ارتفاع الـ TabBar)
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + kTextTabBarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 16,
      title: Text(
        'Facebook',
        style: AppTextStyle.titleLarge.copyWith(
          color: AppColors.blueColor,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: const [
        Icon(Icons.add_circle, color: Colors.black87),
        SizedBox(width: 12),
        Icon(Icons.search, color: Colors.black87),
        SizedBox(width: 12),
        Icon(Icons.messenger, color: Colors.black87),
        SizedBox(width: 16),
      ],
      bottom: TabBar(
        labelColor: AppColors.blueColor,
        unselectedLabelColor: Colors.grey,
        indicatorColor: AppColors.blueColor,
        tabs: const [
          Tab(icon: Icon(Icons.home)),
          Tab(icon: Icon(Icons.ondemand_video_outlined)),
          Tab(icon: Icon(Icons.storefront_outlined)),
          Tab(icon: Icon(Icons.account_circle_outlined)),
          Tab(icon: Icon(Icons.notifications_none)),
          Tab(
            icon: CircleAvatar(
              radius: 12,
              child:  ClipOval(
                child:
              
               Image(image:AssetImage(AppAsset.messi,),height: 24,width: 24

               ,fit: BoxFit.cover,)
              
               
               
               ),
            ),
          ),
        ],
      ),
    );
  }
}