import 'package:flutter/material.dart';
import 'package:wave_pamkiss/data/dummy_data.dart';
import 'package:wave_pamkiss/widget/widget.dart';

import 'full_list_page.dart';
import 'full_list_page2.dart';
import 'full_list_page3.dart';
import 'full_list_page4.dart';
import 'full_list_page5.dart';


class AddonScreen extends StatelessWidget {
  const AddonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BuildTopButton(),
          SizedBox(height: 16),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Recommended",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                       MaterialPageRoute(builder: (_) => FullListPage(
                        title: "Recommended Today",
                        items: recommendedApps,
                       )));
                  },
                  child: Text("See all", style: TextStyle(color: Colors.black),),
                ),
              ],
            ),
          ),          
          SizedBox(
            height: 170,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: recommendedApps.length,
              itemBuilder: (context, index) {
                final app = recommendedApps[index];
                return RecommendedCard(
                    imagePath: app.imagePath,
                    name: app.name,
                  
                );
              },
            ),
          ),

          SizedBox(height: 24),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Your School",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(onPressed: () {
                  Navigator.push(context,
                   MaterialPageRoute(
                    builder: (context) => FullListPage2(
                      title: "Your School",
                      items: yourSchoolApps,
                    )));
                }, child: Text("See all",style: TextStyle(color: Colors.black),),
                ),
              ],
            ),
            ),
            SizedBox(height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(vertical: 16.0),
              itemCount: yourSchoolApps.length,
              itemBuilder: (context, index) {
                final app = yourSchoolApps[index];
                return YourschoolCard(
                  imagePath: app.imagePath, 
                  name: app.name,
                );
              }
              ),
              ),
              SizedBox(height: 24),
              Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "trending",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(onPressed: () {
                   Navigator.push(context,
                   MaterialPageRoute(
                    builder: (context) => FullListPage3(
                      title: "trending",
                      items: trendingApps,
                    )));
                }, child: Text("See all", style: TextStyle(color: Colors.black),),
                ),
              ],
            ),
            ),
            SizedBox(height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(vertical: 16.0),
              itemCount: trendingApps.length,
              itemBuilder: (context, index) {
                final app = trendingApps[index];
                return TrendingCard(
                  imagePath: app.imagePath, 
                  name: app.name,
                );
              }
              ),
              ),
              SizedBox(height: 24),
              Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "game",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(onPressed: () {
                  Navigator.push(context,
                   MaterialPageRoute(
                    builder: (context) => FullListPage4(
                      title: "game",
                      items: trendingApps,
                    )));
                }, child: Text("See all", style: TextStyle(color: Colors.black ),),
                ),
              ],
            ),
            ),
            SizedBox(height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(vertical: 16.0),
              itemCount: trendingApps.length,
              itemBuilder: (context, index) {
                final app = gameApps[index];
                return GameCard(
                  imagePath: app.imagePath, 
                  name: app.name,
                );
              }
              ),
              ),
              SizedBox(height: 24),
              Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Editors choice",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(onPressed: () {
                   Navigator.push(context,
                   MaterialPageRoute(
                    builder: (context) => FullListPage5(
                      title: "Editors choice",
                      items: editorsChoiceApps,
                    )));
                }, child: Text("See all", style: TextStyle(color: Colors.black),),
                ),
              ],
            ),
            ),
            SizedBox(height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(vertical: 16.0),
              itemCount: trendingApps.length,
              itemBuilder: (context, index) {
                final app = editorsChoiceApps[index];
                return EditorschoiceCard(
                  imagePath: app.imagePath, 
                  name: app.name,
                );
              }
              ),
              ),
        ],
      ),
    );
  }

}