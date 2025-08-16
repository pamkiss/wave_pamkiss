import 'package:flutter/material.dart';

class Roundedtabbar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTapChange;
  const Roundedtabbar({
    super.key,
     required this.onTapChange,
      required this.selectedIndex
      });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: 16, vertical: 12.0),
        padding: EdgeInsets.all(4.0),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () => onTapChange(0),
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: selectedIndex == 0 ? Colors.blue : Colors.transparent,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.rss_feed,
                      color: selectedIndex == 0 ? Colors.white: Colors.black),
                      SizedBox(width: 6),
                      Text(
                        'Feeds',
                        style: TextStyle(
                          color: selectedIndex == 0 ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold
                        ),
                      )
                    ],
                  ),
                ),
              ),),
              Expanded(child: GestureDetector(
                onTap: () => onTapChange(1),
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: selectedIndex == 1 ? Colors.blue : Colors.transparent,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.extension,
                      color: selectedIndex == 1 ? Colors.white : Colors.black),
                      SizedBox(width: 6),
                      Text(
                        'Add-on',
                        style: TextStyle(
                          color: selectedIndex == 1 ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  ),
                ),
              ))
          ],
        ),
    );
  }
}