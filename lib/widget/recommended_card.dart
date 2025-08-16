import 'package:flutter/material.dart';


class RecommendedCard extends StatelessWidget {
  final String imagePath;
  final String name;
  const RecommendedCard({
    super.key,
     required this.imagePath, 
     required this.name
     });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      margin: EdgeInsets.only(right: 12.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
          child: Stack(
            alignment: Alignment.bottomLeft,
            children: [
              Image.asset(
              imagePath,
               height: 140, 
               width: 120,
                fit: BoxFit.cover,
                ),
                Container(
                  height: 30,
                  width: double.infinity,
                  color: Colors.black.withOpacity(0.5),
                  padding: EdgeInsets.symmetric(horizontal: 6.0),
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    name,
                    style: TextStyle(color: Colors.white,
                    fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                )
        ],
      ),
    ),
  );
  }
}