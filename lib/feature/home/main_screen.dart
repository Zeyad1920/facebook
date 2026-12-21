
import 'package:assignment_facebook/feature/home/widget/appbar_itm_widget.dart';
import 'package:assignment_facebook/feature/home/widget/home_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBarWidget(),
        
          body: const TabBarView(
            children: [
              HomeWidget(), // هنا هنبني الـ Stories والـ Posts
              Center(child: Text('Videos Tab')),
              Center(child: Text('Marketplace Tab')),
              Center(child: Text('Profile Tab')),
              Center(child: Text('Notifications Tab')),
              Center(child: Text('Menu Tab')),
            ],
          ),
      
      
          
      ),
    );
  }
}
