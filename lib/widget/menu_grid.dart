import 'package:flutter/material.dart';
import 'package:wave_pamkiss/screens.dart/events_page.dart';
import 'package:wave_pamkiss/screens.dart/messages_page.dart';
import 'menu_item.dart';

class MenuGrid extends StatelessWidget {
  const MenuGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        MenuItem(
          icon: Icons.event,
           title: "Events",
            bgColor: Color(0xFFEAF4FF),
            onTap: () {
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context)=> EventsPage()));
            }, ),
        MenuItem(
          icon: Icons.sports_soccer,
           title: "Scooref",
            bgColor: Color(0xFFF3EBFF),
            onTap: () {},
            ),
        MenuItem(
          icon: Icons.mail_outline,
           title: "Inbox",
            bgColor: Color(0xFFFFF0E6),
            onTap: () {
              Navigator.push(
                context, MaterialPageRoute(builder: (_) => MessagesPage()),);
            },
            ),
        MenuItem(
          icon: Icons.people_alt_outlined,
           title: "Referral",
            bgColor: Color(0xFFE6FAEF),
            onTap: () {},
            ),
      ],
      );
  }
}