import 'package:assignment_facebook/core/styles/app_asset.dart';
import 'package:flutter/material.dart';

class CreatePostItm extends StatelessWidget {
  const CreatePostItm();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: const [
CircleAvatar(
              radius: 16,
              child:  ClipOval(
                child:
              
               Image(image:AssetImage(AppAsset.messi,),height: 30,width: 30

               ,fit: BoxFit.cover,)
              
               
               
               ),
            ),          SizedBox(width: 12),
          Expanded(
            child: Text(
              "What's in Your Mind?",
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
          ),
          Icon(Icons.photo_library, color: Colors.green),
        ],
      ),
    );
  }
}
