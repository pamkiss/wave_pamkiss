import 'package:flutter/material.dart';
import 'package:wave_pamkiss/screens.dart/Addon/addon_screen.dart';
import 'package:wave_pamkiss/screens.dart/Feed/feed_screen.dart';
import 'package:wave_pamkiss/widget/roundedTabBar.dart';

import '../widget/circle_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTab  = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
          headerSliverBuilder: (context, _) => [
            SliverAppBar(
              backgroundColor: Colors.blue,
            title: Text(
              'SCOODENT',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28.0,
                fontWeight: FontWeight.bold,
                letterSpacing: -1.2,
              ),
              ),
              centerTitle: false,
              floating: true,
              snap: true,
              actions: [
        CircleButton(
          icon: Icons.search,
           iconSize: 30.0,
            onPressed: () => print('search'),
            ),
            CircleButton(
          icon: Icons.edit,
           iconSize: 30.0,
            onPressed: () => print('edit'),
            ),
           ],
          ),
        ],
        
        body: Column(
          children: [
            Roundedtabbar(onTapChange: (index) {
              setState(() {
                selectedTab = index;
              });
            },
             selectedIndex: selectedTab,
             ),
             Expanded(
              child: selectedTab == 0
          ? FeedScreen()
          : AddonScreen(),
      ),
      ],
      ),
      ),
      );
  }
}